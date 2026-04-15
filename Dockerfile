FROM 
# Container hostname is set by the gitlab-runner hosts config.toml (Here it is gitlab-runner)
ENV AWS_ACCESS_KEY_ID=${AWS_ACCESS_KEY_ID}
ENV AWS_SECRET_ACCESS_KEY=${AWS_SECRET_ACCESS_KEY}
ENV USER_UID=1212
ENV USER="container-user"
ENV USER_HOME="/home/${USER}"
SHELL ["/bin/bash","-c"]
RUN useradd -d ${USER_HOME} -s /bin/bash -N -u ${USER_UID} ${USER} && \
    echo "${USER} ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers
USER container-user
WORKDIR /home/container-user
ENV CONDA_PREFIX="${USER_HOME}/conda"
COPY --chown=container-user:root . ./

RUN sudo dnf install dnf-plugins-core -y; \
    sudo dnf config-manager addrepo --from-repofile=https://rpm.releases.hashicorp.com/fedora/hashicorp.repo -y; \
    sudo dnf install terraform -y; \
    sudo dnf install awscli2 -y
RUN bash ./project_image_dependencies/Miniforge3.sh -b -p $CONDA_PREFIX; \
    rm ./Miniforge3.sh; \
    source "$CONDA_PREFIX/etc/profile.d/conda.sh"; \
    source "$CONDA_PREFIX/etc/profile.d/mamba.sh"; \
    mamba shell init; \
    mamba activate; \
    echo "alias conda='mamba'" >> .bashrc; \
    echo "mamba activate" >> .bashrc

RUN conda env create -f dev_environment.yml -y

RUN bash cd ./project_image_dependencies/terraform; \
    terraform init; && \
    terraform apply -yes; &&\
    terraform state list; &&\
    terraform output; && \
    aws configure list; && \
    conda activate pennymac_code_assignment -y; && \


    
    terraform destroy -auto-approve
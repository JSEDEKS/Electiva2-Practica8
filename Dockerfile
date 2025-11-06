FROM ubuntu:22.04

# Actualiza e instala SSH
RUN apt-get update && apt-get install -y openssh-server sudo && \
    mkdir /var/run/sshd

# Crea usuario ansible con contraseña 'ansible'
RUN useradd -m -s /bin/bash ansible && echo "ansible:ansible" | chpasswd

# Da permisos de sudo sin contraseña
RUN echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Permite login por SSH con contraseña
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

EXPOSE 22 

CMD ["/usr/sbin/sshd", "-D"]

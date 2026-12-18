if [ $1 == 8 ]; then
    sudo archlinux-java set java-8-openjdk
elif [ $1 == 21 ]; then
    sudo archlinux-java set java-21-openjdk
elif [ $1 == 25 ]; then
    sudo archlinux-java set java-25-openjdk
elif [ $1 = "-s" ] || [ $1 = "s" ]; then
    archlinux-java status
elif [ $1 = "-g" ] || [ $1 = "g" ]; then
    archlinux-java get
fi

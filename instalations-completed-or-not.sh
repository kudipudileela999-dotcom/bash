echo "========================================="
echo " Installed Versions"
echo "========================================="

docker --version || true

kubectl version --client || true

terraform version || true

echo ""
echo "========================================="
echo " Installation Completed Successfully"
echo "========================================="
echo ""
echo "NOTE:"
echo "Logout and login again for Docker group"
echo "or run:"
echo "newgrp docker"
echo ""

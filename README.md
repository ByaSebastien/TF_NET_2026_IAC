# Command to generate secret : 
```sh
az ad sp create-for-rbac --name "github-actions-sp" --role contributor --scopes /subscriptions/YOUR_SUBID --sdk-auth
```

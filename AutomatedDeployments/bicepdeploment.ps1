$projectName = Read-Host -Prompt "Enter a project name for generating resource names"
$location = Read-Host -Prompt "Enter azure location (e.g., southern africa)"
$adminUser = Read-Host -Prompt "Enter SQL server admin username"
$adminPassword = Read-Host -Prompy "Enter SQL server admin password" -AsSecureString

$resourceGroupName = "${projectName}rg"

# create a new resource
New-AzResourceGroup -Name $resourceGroupName -Location $location

# Deploy resource using Bicep file
New-AzResourceGroupDeployment -ResourceGroupName $resourceGroupName -TemplateFile ./main.bicep -adminstratorLogin $administratorLoginPassword $adminPassword
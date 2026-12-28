# helm
## Getting started
In duke values.yaml exist using which package is created with name: "duke-0.1.0.tgz"

##HELM BASIC CMDS###
helm version (Check version)
helm create <pkg_name>
edit values.yaml
edit svc.yml in templates
helm add . (create package for current chart)
come out of chart directory
helm install <release-name> <package-name> -n duke --create-namespace 
helm list -n duke
helm upgrade <release-name> <package-name> -n duke -f values.yaml (if any chnages in values.yaml and want to apply it)

##How to run this helm via script:
./install.sh - to install helm
./helm_custom_img.sh - to install your custom image
./helm_mongo.sh - to install bultin image
./helm_upgrade.sh - to upgrade helm to some other version
./rollback.sh - to revert it back to older revision version


#Post this output will be like below:
helm list -A
NAME            NAMESPACE       REVISION        UPDATED                                 STATUS          CHART                           APP VERSION
mongodb         mongo           1               2026-12-28 07:56:41.022305754 +0000 UTC deployed        mongodb-20.0.26                 9.0.9      
my-devops       devops          5               2026-12-28 07:52:13.120985274 +0000 UTC deployed        devops-0.1.0                    1.16.0        

duke helm on  main ➜  kubectl get all -A
NAMESPACE     NAME                                          READY   STATUS      RESTARTS   AGE
devops        pod/my-devops-6ffc87c4d-7lkqv                 1/1     Running     0          5m48s
devops        pod/my-devops-6ffc87c4d-6zwgk                 1/1     Running     0          5m46s
devops        pod/my-devops-6ffc87c4d-wcsdx                 1/1     Running     0          5m44s
mongo         pod/mongodb-7cdccd44f-72swr                   1/1     Running     0          80s

NAMESPACE     NAME                     TYPE           CLUSTER-IP     EXTERNAL-IP    PORT(S)                      AGE
default       service/kubernetes       ClusterIP      10.43.0.1      <none>         443/TCP                      95m
devops        service/my-devops        ClusterIP      10.43.39.32    <none>         80/TCP                       19m
mongo         service/mongodb          ClusterIP      10.43.29.13    <none>         27017/TCP                    80s


NAMESPACE     NAME                                     READY   UP-TO-DATE   AVAILABLE   AGE
devops        deployment.apps/my-devops                3/3     3            3           19m
mongo         deployment.apps/mongodb                  1/1     1            1           80s

NAMESPACE     NAME                                                DESIRED   CURRENT   READY   AGE
devops        replicaset.apps/my-devops-555b49fd9b                0         0         0       18m
devops        replicaset.apps/my-devops-6ffc87c4d                 3         3         3       19m
devops        replicaset.apps/my-devops-f569db8bf                 0         0         0       9m51s
mongo         replicaset.apps/mongodb-7cdccd44f                   1         1         1       80s
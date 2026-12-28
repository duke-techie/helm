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


#Post thi output will be like below:
kubectl get all -A
NAMESPACE     NAME                                          READY   STATUS      RESTARTS   AGE
duke          pod/my-duke-6d4db8fcf8-x2z5j                  1/1     Running     0          3m35s
duke          pod/my-duke-6d4db8fcf8-kx9b4                  1/1     Running     0          3m20s
duke          pod/my-duke-6d4db8fcf8-9psbv                  1/1     Running     0          3m20s
mongo         pod/mongodb-7cdccd44f-662gv                   1/1     Running     0          34s

NAMESPACE     NAME                     TYPE           CLUSTER-IP      EXTERNAL-IP     PORT(S)                      AGE
default       service/kubernetes       ClusterIP      10.43.0.1       <none>          443/TCP                      146m
duke          service/my-duke          ClusterIP      10.43.237.226   <none>          80/TCP                       3m35s
mongo         service/mongodb          ClusterIP      10.43.136.175   <none>          27017/TCP                    34s

NAMESPACE     NAME                                    DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR   AGE
kube-system   daemonset.apps/svclb-traefik-d0c5439f   1         1         1       1            1           <none>          146m

NAMESPACE     NAME                                     READY   UP-TO-DATE   AVAILABLE   AGE
duke          deployment.apps/my-duke                  3/3     3            3           3m35s
mongo         deployment.apps/mongodb                  1/1     1            1           34s

NAMESPACE     NAME                                                DESIRED   CURRENT   READY   AGE
duke          replicaset.apps/my-duke-6d4db8fcf8                  3         3         3       3m35s
mongo         replicaset.apps/mongodb-7cdccd44f                   1         1         1       34s

NAMESPACE   NAME                                          REFERENCE            TARGETS   MINPODS   MAXPODS   REPLICAS   AGE
duke        horizontalpodautoscaler.autoscaling/my-duke   Deployment/my-duke   1%/40%    3         5         3          3m35s

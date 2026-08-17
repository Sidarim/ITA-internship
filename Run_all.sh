#!/bin/bash

#w0s=("-1.1" "-0.9" "-0.7" "-0.5" "-0.3" "-0.1" "0.1" "0.3" "0.5" "0.7" "0.8")
#was=("-1" "0" "1" "2" "3" "4")
#aks=("-1" "-0.8" "-0.6" "-0.4" "-0.2" "0" "0.2" "0.4" "0.6" "0.8" "1") # after testing
#abs=("-1" "-0.8" "-0.6" "-0.4" "-0.2" "0" "0.2" "0.4" "0.6" "0.8" "1")
#ams=("-1" "-0.8" "-0.6" "-0.4" "-0.2" "0" "0.2" "0.4" "0.6" "0.8" "1")

#w0s=("-1.1" "-1" "-0.5" "0" "0.5" "1")
#was=("-1" "0" "1" "2" "3" "4")
#aks=("3000" "0" "3.e5" "3" "30" "300" "3.e4" "0.3")
#abs=("3000" "0" "3.e5" "3" "30" "300" "3.e4" "0.3")
#ams=("3000" "0" "3.e5" "3" "30" "300" "3.e4" "0.3")

w0s=("-1.1" "-1" "-0.9" "0" "1")
was=("-1" "0" "1")
aks=("0" "-3" "-30" "-300" "-3000" "-3.e7" "-3.e6" "-3.e4" "-3.e5" "3" "30" "300" "3000" "30000" "3.e5" "3.e6" "3.e7")
#aks=("0")
abs=("0" "-3" "3" "2.5" "-2.5" "-2" "-1.5" "-1" "-0.5" "0" "0.5" "1" "1.5" "2")
ams=("0")

for ((i = 0; i < ${#w0s[@]} ; i++)); do
    for ((j = 0; j < ${#was[@]}; j++)); do
        for ((k = 0; k < ${#aks[@]}; k++)); do
            for ((l = 0; l < ${#abs[@]}; l++)); do
                for ((m = 0; m < ${#ams[@]}; m++)); do
                    SECONDS=0
                    w0=${w0s[$i]}
                    wa=${was[$j]}
                    ak=${aks[$k]}
                    ab=${abs[$l]}
                    am=${ams[$m]}
                    output_dir='Data/NotStable/'
                    output_name='w0_'$w0'_wa_'$wa'_ak_'$ak'_ab_'$ab'_am_'$am
                    echo $output_name
                
                    # Creat directory if it doesn't exist
                    [ ! -d "$output_dir$output_name" ] && mkdir -p "$output_dir$output_name"
            
                    # modify the settings file!
                    sed -e 's/expansion_smg = 0.685, -1.1, 0.8/expansion_smg = 0.685, '$w0', '$wa'/g' -e 's/parameters_smg = 1., 0., 0., 0., 1./parameters_smg = '$ak', '$ab', '$am', 0., 1./g' w0wa.ini > settings_$output_name.ini
                    sed -e 's/.\/class settings.ini/.\/class settings_'$output_name'.ini/g' run_single.sh > run_$output_name.sh
            
                    cp class $output_dir$output_name/
                    chmod 755 $output_dir$output_name/class
                    
                    mv settings_$output_name.ini run_$output_name.sh $output_dir$output_name/
                    [ ! -d "$output_dir$output_name/output" ] && mkdir -p $output_dir$output_name/output
                    screen -dmS "$output_name" bash -c "cd $output_dir$output_name; bash run_$output_name.sh; sleep 90; rm class"
                    duration=$SECONDS
                    echo "Step duration: $((duration / 60)) min $((duration % 60)) s"
                done
            done
        done
    done
done
create or replace procedure day02
as

    gc_input_string constant varchar2(5000) := 'yvrybrryrbobrovvbrbrvovooyvrvrbbbvybborrbrbbbrryoyorbrbybrbvbvbrobrobrvoorbrvyvvvboboborvvvrryrobyovvobbyyyrorryvyvoyovybbrvrvvbyvroyrvvobvobvoyyrrvbooobbvovbvbboroobbvbbvvbryybrooybrvryobroboovrvvrbobbryrobvobbborrovyvvvbrrrybrvvvyrovvvvoororvoobbbbbyvooyvvovvooroovvvrybbvvrrbyvrooororboyyrvooyvboorvobbbbobrrrbvobvvbrvvvorrrvobvyovvvbyrrovbbboroovrroovoyrrrrvooybrbybrbbvboooobvvobyvyrrrbvbobbrybovbbvbvoobbvbrrvbyvobbbboorrvyorvvvvobrrvroovrrrrrbbobbvyrbvvrrvoorvrvrovobybvrbbvbbyvrvbrrbbyooroybbboorrrvbvbvoybyvbbyborrvvrbboyvrrvrbbvybrbvbyvybyybvbrbrvrbyrbrobobrbrovbvvvyvbyobrvobvrvryryvvrbvyrobbovbovryooroybbbvvvbbbbrvybbbrrorvvorrbobyybbrovyvrbbbrorvvyvvvvrrobyvrvbyvbbbrroorvvbvvvbbrrbyrrrbvbvrbrybroboobrrvbbvbrobyrbvbbbvbbybborrvbrrryyrrvbvybyorbbvoyrbyboobrbybroobbvbbbobbybovoooroovvvobyrovrybryovrryyorrbbbrbbyrrrroorrvvbovvvorbbyroybvrrobyvroyoyyrryrorrrbvvbyvobbbovbybyrvrryrvvbobbyobyybroyvvrrvrvboyvorvyyoboobryvbobbbrvbvyvrvyvb';
    g_next_stop varchar2(1) := substr(gc_input_string,1,1);  --init to 1st position;
    g_last_stop varchar2(1) := NULL;
    g_total_distance number := 0;
    g_current_location varchar2(1);
    g_distance number := 0;

    function f_calc_distance
    return number
    is    
        lc_key CONSTANT varchar2(6) := 'roygbv';
        l_start_location number;
        l_return number := 0;  
        l_next_stop varchar2(1) := g_next_stop;
    begin
         
        l_start_location := instr(lc_key,nvl(g_last_stop,'r'));
        
        if (l_next_stop = substr(lc_key,l_start_location,1))
        then
            l_return := 6;  --if the next stop is the same as the last stop we know we are going 6 stops
        else
        --count them
            while (l_next_stop <> substr(lc_key,l_start_location,1)) loop

                l_return := l_return + 1;

                l_start_location := l_start_location + 1;

                if (l_start_location > length(lc_key))
                then
                    l_start_location := 1;
             end if;

            end loop;
        end if;
        g_last_stop := l_next_stop;
        dbms_output.put_line(l_return);
        return l_return;

    end f_calc_distance;


begin

    for i in 1..length(gc_input_string) loop

        g_next_stop := substr(gc_input_string,i,1);

        g_total_distance := g_total_distance + f_calc_distance;

    end loop;
    dbms_output.put_line(g_total_distance);
end;
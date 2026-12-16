import PlLaw.Ext

/-! DU/2019/1309: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1309
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1020" => .uchylony
  | "DU/2018/1188" => .uchylony
  | "DU/2018/1496" => .uchylony
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2018/1716" => .obowiazujacy
  | "DU/2018/1916" => .uchylony
  | "DU/2018/2204" => .uchylony
  | "DU/2018/2321" => .uchylony
  | "DU/2018/2348" => .obowiazujacy
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2018/2363" => .uchylony
  | "DU/2018/2529" => .obowiazujacy
  | "DU/2018/737" => .uchylony
  | "DU/2018/756" => .obowiazujacy
  | "DU/2018/845" => .uchylony
  | "DU/2019/1018" => .obowiazujacy
  | "DU/2019/1078" => .obowiazujacy
  | "DU/2019/1148" => .uchylony
  | "DU/2019/1182" => .uchylony
  | "DU/2019/1186" => .uchylony
  | "DU/2019/1256" => .uchylony
  | "DU/2019/1265" => .uchylony
  | "DU/2019/1287" => .obowiazujacy
  | "DU/2019/1302" => .uchylony
  | "DU/2019/270" => .obowiazujacy
  | "DU/2019/492" => .obowiazujacy
  | "DU/2019/506" => .uchylony
  | "DU/2019/630" => .obowiazujacy
  | "DU/2019/725" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/865" => .uchylony
  | "DU/2019/916" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/1529"⟩, ⟨167, "DU/2018/2354"⟩, ⟨167, "DU/2019/730"⟩, ⟨167, "DU/1982/147"⟩, ⟨170, "DU/1984/268"⟩, ⟨171, "DU/2019/730"⟩, ⟨171, "DU/1989/163"⟩, ⟨172, "DU/1990/95"⟩, ⟨173, "DU/2019/1018"⟩, ⟨173, "DU/1992/86"⟩, ⟨174, "DU/1994/388"⟩, ⟨179, "DU/1994/414"⟩, ⟨183, "DU/2018/1540"⟩, ⟨183, "DU/2018/2529"⟩, ⟨183, "DU/1995/654"⟩, ⟨208, "DU/2018/2348"⟩, ⟨208, "DU/2019/270"⟩, ⟨208, "DU/2019/492"⟩, ⟨208, "DU/2019/801"⟩, ⟨208, "DU/1997/741"⟩, ⟨223, "DU/2001/27"⟩, ⟨226, "DU/2001/733"⟩, ⟨234, "DU/2018/1540"⟩, ⟨234, "DU/2002/1922"⟩, ⟨243, "DU/2016/2261"⟩, ⟨246, "DU/2016/2259"⟩, ⟨247, "DU/2018/756"⟩, ⟨247, "DU/1964/93"⟩, ⟨248, "DU/2019/630"⟩, ⟨254, "DU/2018/1540"⟩, ⟨257, "DU/2018/1716"⟩, ⟨287, "DU/2019/1078"⟩, ⟨287, "DU/2019/1287"⟩, ⟨287, "DU/2017/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2363"⟩, ⟨167, "DU/2018/1916"⟩, ⟨170, "DU/2019/1256"⟩, ⟨171, "DU/2019/725"⟩, ⟨172, "DU/2019/506"⟩, ⟨173, "DU/2019/865"⟩, ⟨174, "DU/2018/737"⟩, ⟨179, "DU/2019/1186"⟩, ⟨183, "DU/2018/1020"⟩, ⟨208, "DU/2018/2204"⟩, ⟨223, "DU/2018/845"⟩, ⟨226, "DU/2019/1182"⟩, ⟨234, "DU/2018/1188"⟩, ⟨235, "DU/2018/2321"⟩, ⟨243, "DU/2019/1265"⟩, ⟨246, "DU/2019/1302"⟩, ⟨248, "DU/2018/1496"⟩, ⟨257, "DU/2019/916"⟩, ⟨287, "DU/2019/1148"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1309

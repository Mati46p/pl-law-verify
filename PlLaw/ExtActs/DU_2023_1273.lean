import PlLaw.Ext

/-! DU/2023/1273: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1273
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/168" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2020/2065" => .obowiazujacy
  | "DU/2020/2261" => .obowiazujacy
  | "DU/2021/678" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1138" => .uchylony
  | "DU/2022/1360" => .uchylony
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1816" => .obowiazujacy
  | "DU/2022/2142" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2236" => .obowiazujacy
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2375" => .obowiazujacy
  | "DU/2022/546" => .obowiazujacy
  | "DU/2022/916" => .uchylony
  | "DU/2023/1072" => .uchylony
  | "DU/2023/1259" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/259" => .uchylony
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/338" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/475" => .uchylony
  | "DU/2023/659" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/919" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2022/1079"⟩, ⟨81, "DU/2023/803"⟩, ⟨81, "DU/1960/168"⟩, ⟨84, "DU/2015/222"⟩, ⟨94, "DU/2023/1273"⟩, ⟨94, "DU/2009/1240"⟩, ⟨99, "DU/1997/553"⟩, ⟨100, "DU/2022/1726"⟩, ⟨100, "DU/2022/2185"⟩, ⟨100, "DU/2022/2375"⟩, ⟨100, "DU/2004/880"⟩, ⟨101, "DU/2022/1816"⟩, ⟨101, "DU/2011/322"⟩, ⟨102, "DU/2022/546"⟩, ⟨102, "DU/2001/811"⟩, ⟨103, "DU/1985/49"⟩, ⟨104, "DU/1995/243"⟩, ⟨105, "DU/2020/2065"⟩, ⟨105, "DU/2015/881"⟩, ⟨106, "DU/2002/1661"⟩, ⟨161, "DU/1960/168"⟩, ⟨180, "DU/1960/168"⟩, ⟨182, "DU/1960/168"⟩, ⟨183, "DU/2023/803"⟩, ⟨183, "DU/2002/1270"⟩, ⟨199, "DU/2022/2337"⟩, ⟨199, "DU/2022/2339"⟩, ⟨199, "DU/2023/326"⟩, ⟨199, "DU/1964/93"⟩, ⟨263, "DU/2020/2261"⟩, ⟨263, "DU/1989/104"⟩, ⟨266, "DU/1989/104"⟩, ⟨341, "DU/2002/1270"⟩, ⟨367, "DU/1960/168"⟩, ⟨421, "DU/2022/2236"⟩, ⟨421, "DU/2023/412"⟩, ⟨421, "DU/2023/919"⟩, ⟨421, "DU/2006/1635"⟩, ⟨424, "DU/2006/1658"⟩, ⟨431, "DU/2011/168"⟩, ⟨443, "DU/2009/1240"⟩, ⟨450, "DU/2023/1273"⟩, ⟨460, "DU/2023/1273"⟩, ⟨462, "DU/2015/222"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨81, "DU/2023/775"⟩, ⟨84, "DU/2023/475"⟩, ⟨94, "DU/2023/1270"⟩, ⟨99, "DU/2022/1138"⟩, ⟨100, "DU/2022/916"⟩, ⟨103, "DU/2023/338"⟩, ⟨104, "DU/2023/1072"⟩, ⟨106, "DU/2023/659"⟩, ⟨183, "DU/2023/259"⟩, ⟨199, "DU/2022/1360"⟩, ⟨421, "DU/2022/2142"⟩, ⟨424, "DU/2023/1259"⟩, ⟨431, "DU/2021/678"⟩, ⟨443, "DU/2023/1270"⟩, ⟨462, "DU/2023/475"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1273

import PlLaw.Ext

/-! DU/2019/125: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_125
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2014/24" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/1997/557"⟩, ⟨13, "DU/1997/555"⟩, ⟨13, "DU/1999/930"⟩, ⟨13, "DU/2001/1148"⟩, ⟨13, "DU/2014/24"⟩, ⟨13, "DU/2016/177"⟩, ⟨13, "DU/2022/1700"⟩, ⟨49, "DU/2018/1000"⟩, ⟨71, "DU/1960/168"⟩, ⟨157, "DU/2022/1700"⟩, ⟨168, "DU/2002/1204"⟩, ⟨406, "DU/1960/168"⟩, ⟨408, "DU/1960/168"⟩, ⟨413, "DU/2002/1270"⟩, ⟨419, "DU/2018/1000"⟩, ⟨421, "DU/1964/296"⟩, ⟨427, "DU/2018/1000"⟩, ⟨429, "DU/2018/1000"⟩, ⟨443, "DU/2010/523"⟩, ⟨471, "DU/2018/1000"⟩, ⟨474, "DU/2022/1700"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨431, "DU/1997/883"⟩, ⟨436, "DU/1997/883"⟩, ⟨439, "DU/1997/883"⟩, ⟨471, "DU/1997/883"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_125

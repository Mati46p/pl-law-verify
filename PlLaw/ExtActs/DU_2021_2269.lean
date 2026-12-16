import PlLaw.Ext

/-! DU/2021/2269: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2269
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1093" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/317"⟩, ⟨67, "DU/1997/602"⟩, ⟨74, "DU/1997/602"⟩, ⟨113, "DU/1997/602"⟩, ⟨114, "DU/1997/602"⟩, ⟨120, "DU/1971/114"⟩, ⟨121, "DU/1991/350"⟩, ⟨128, "DU/1992/86"⟩, ⟨135, "DU/1997/348"⟩, ⟨141, "DU/2018/317"⟩, ⟨143, "DU/1997/602"⟩, ⟨143, "DU/2018/317"⟩, ⟨144, "DU/2000/1321"⟩, ⟨149, "DU/2001/627"⟩, ⟨150, "DU/2004/1546"⟩, ⟨156, "DU/2004/1546"⟩, ⟨157, "DU/2011/151"⟩, ⟨158, "DU/2011/981"⟩, ⟨159, "DU/2019/2019"⟩, ⟨161, "DU/2015/478"⟩, ⟨161, "DU/2016/831"⟩, ⟨163, "DU/2020/374"⟩, ⟨163, "DU/2005/1538"⟩, ⟨164, "DU/2021/1093"⟩, ⟨264, "DU/1971/114"⟩, ⟨264, "DU/1997/348"⟩, ⟨264, "DU/2011/151"⟩, ⟨264, "DU/2021/1093"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2269

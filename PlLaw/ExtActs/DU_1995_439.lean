import PlLaw.Ext

/-! DU/1995/439: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_439
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/58" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/2018/646"⟩, ⟨23, "DU/2005/565"⟩, ⟨113, "DU/2015/1240"⟩, ⟨171, "DU/2001/1198"⟩, ⟨173, "DU/1997/938"⟩, ⟨173, "DU/2002/1178"⟩, ⟨180, "DU/1997/938"⟩, ⟨182, "DU/2009/1240"⟩, ⟨220, "DU/1964/93"⟩, ⟨398, "DU/2024/1221"⟩, ⟨444, "DU/2009/1240"⟩, ⟨506, "DU/2017/59"⟩, ⟨507, "DU/2018/646"⟩, ⟨526, "DU/2018/646"⟩, ⟨549, "DU/2018/647"⟩, ⟨551, "DU/2017/59"⟩, ⟨605, "DU/2002/1204"⟩, ⟨617, "DU/2018/1668"⟩, ⟨639, "DU/1989/163"⟩, ⟨640, "DU/1989/163"⟩, ⟨649, "DU/2021/1641"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨680, "DU/1982/58"⟩, ⟨706, "DU/1982/58"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_439

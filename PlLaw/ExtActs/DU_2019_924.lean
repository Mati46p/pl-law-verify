import PlLaw.Ext

/-! DU/2019/924: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_924
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2018/1076" => .obowiazujacy
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/2134" => .uchylony
  | "DU/2018/2220" => .uchylony
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2018/511" => .uchylony
  | "DU/2018/998" => .uchylony
  | "DU/2019/303" => .obowiazujacy
  | "DU/2019/577" => .obowiazujacy
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/869" => .uchylony
  | "DU/2019/900" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2354"⟩, ⟨0, "DU/2019/60"⟩, ⟨0, "DU/2019/303"⟩, ⟨0, "DU/2019/577"⟩, ⟨0, "DU/2019/730"⟩, ⟨0, "DU/2016/195"⟩, ⟨62, "DU/1997/776"⟩, ⟨63, "DU/1997/926"⟩, ⟨66, "DU/2003/2255"⟩, ⟨67, "DU/2018/1076"⟩, ⟨67, "DU/2018/1544"⟩, ⟨67, "DU/2018/2245"⟩, ⟨67, "DU/2019/730"⟩, ⟨67, "DU/2011/887"⟩, ⟨101, "DU/2009/1240"⟩, ⟨102, "DU/2009/1240"⟩, ⟨105, "DU/2009/1240"⟩, ⟨106, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2134"⟩, ⟨62, "DU/2018/511"⟩, ⟨63, "DU/2019/900"⟩, ⟨66, "DU/2018/2220"⟩, ⟨67, "DU/2018/998"⟩, ⟨101, "DU/2019/869"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_924

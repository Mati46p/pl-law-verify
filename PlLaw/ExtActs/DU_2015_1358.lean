import PlLaw.Ext

/-! DU/2015/1358: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1358
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/619" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2015/1358" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2018/466" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1505" => .uchylony
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2325" => .uchylony
  | "DU/2019/869" => .uchylony
  | "DU/2020/1383" => .uchylony
  | "DU/2020/1796" => .uchylony
  | "DU/2020/224" => .uchylony
  | "DU/2020/251" => .uchylony
  | "DU/2020/277" => .uchylony
  | "DU/2020/285" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/875"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2015/1358"⟩, ⟨1, "DU/2020/875"⟩, ⟨107, "DU/2009/1240"⟩, ⟨110, "DU/2009/1240"⟩, ⟨111, "DU/2020/285"⟩, ⟨111, "DU/2015/222"⟩, ⟨147, "DU/1960/168"⟩, ⟨151, "DU/2002/1270"⟩, ⟨164, "DU/1964/93"⟩, ⟨180, "DU/2002/1270"⟩, ⟨196, "DU/2015/222"⟩, ⟨197, "DU/2009/1240"⟩, ⟨229, "DU/2010/618"⟩, ⟨229, "DU/2010/619"⟩, ⟨254, "DU/2011/1092"⟩, ⟨267, "DU/2011/1092"⟩, ⟨299, "DU/2015/222"⟩, ⟨309, "DU/2008/634"⟩, ⟨311, "DU/2019/2020"⟩, ⟨311, "DU/2009/619"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/251"⟩, ⟨107, "DU/2019/869"⟩, ⟨111, "DU/2020/277"⟩, ⟨151, "DU/2019/2325"⟩, ⟨229, "DU/2020/1383"⟩, ⟨229, "DU/2020/1796"⟩, ⟨254, "DU/2020/224"⟩, ⟨309, "DU/2019/1505"⟩, ⟨311, "DU/2018/466"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1358

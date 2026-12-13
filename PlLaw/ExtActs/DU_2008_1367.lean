import PlLaw.Ext

/-! DU/2008/1367: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1367
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1959/62" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2000/295" => .uchylony
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1823" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1758" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/532" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1944" => .uchylony
  | "DU/2005/1997" => .uchylony
  | "DU/2005/788" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/1694" => .uchylony
  | "DU/2006/1695" => .uchylony
  | "DU/2007/1095" => .uchylony
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2007/1287" => .obowiazujacy
  | "DU/2007/732" => .obowiazujacy
  | "DU/2007/818" => .obowiazujacy
  | "DU/2007/982" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2008/1056" => .obowiazujacy
  | "DU/2008/1112" => .obowiazujacy
  | "DU/2008/1198" => .obowiazujacy
  | "DU/2008/1199" => .obowiazujacy
  | "DU/2008/305" => .obowiazujacy
  | "DU/2008/415" => .uchylony
  | "DU/2008/416" => .obowiazujacy
  | "DU/2008/728" => .uchylony
  | "DU/2008/850" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨149, "DU/2005/788"⟩, ⟨149, "DU/2005/1538"⟩, ⟨149, "DU/2008/1112"⟩, ⟨149, "DU/1920/178"⟩, ⟨150, "DU/1959/62"⟩, ⟨151, "DU/2007/1280"⟩, ⟨151, "DU/2007/1287"⟩, ⟨152, "DU/2007/732"⟩, ⟨152, "DU/2007/982"⟩, ⟨152, "DU/2008/1199"⟩, ⟨152, "DU/1990/461"⟩, ⟨155, "DU/1990/462"⟩, ⟨163, "DU/2000/1118"⟩, ⟨164, "DU/2002/1270"⟩, ⟨165, "DU/2007/818"⟩, ⟨165, "DU/2008/416"⟩, ⟨165, "DU/2003/1176"⟩, ⟨178, "DU/2008/1056"⟩, ⟨178, "DU/2004/593"⟩, ⟨181, "DU/2008/416"⟩, ⟨181, "DU/2008/850"⟩, ⟨181, "DU/2008/1056"⟩, ⟨185, "DU/2004/2135"⟩, ⟨186, "DU/2006/1043"⟩, ⟨186, "DU/2007/818"⟩, ⟨195, "DU/2006/1635"⟩, ⟨203, "DU/2007/1170"⟩, ⟨203, "DU/2008/1198"⟩, ⟨204, "DU/2007/1280"⟩, ⟨204, "DU/2008/305"⟩, ⟨204, "DU/2008/1348"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/1694"⟩, ⟨0, "DU/2003/1175"⟩, ⟨149, "DU/2004/1758"⟩, ⟨150, "DU/2000/295"⟩, ⟨151, "DU/2002/1823"⟩, ⟨151, "DU/2004/1808"⟩, ⟨152, "DU/2005/1944"⟩, ⟨155, "DU/2005/1997"⟩, ⟨163, "DU/2004/532"⟩, ⟨165, "DU/2006/1695"⟩, ⟨178, "DU/2008/728"⟩, ⟨181, "DU/2008/415"⟩, ⟨181, "DU/2004/1001"⟩, ⟨184, "DU/2007/1095"⟩, ⟨184, "DU/2004/1807"⟩, ⟨185, "DU/2008/1027"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1367

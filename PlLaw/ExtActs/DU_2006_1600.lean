import PlLaw.Ext

/-! DU/2006/1600: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1600
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1980/18" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1993/154" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/42" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/1041" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/1121" => .uchylony
  | "DU/1998/717" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/412" => .obowiazujacy
  | "DU/1999/932" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1070" => .uchylony
  | "DU/2000/295" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1384" => .uchylony
  | "DU/2001/1403" => .uchylony
  | "DU/2001/953" => .uchylony
  | "DU/2002/109" => .uchylony
  | "DU/2002/1231" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/981" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2003/1502" => .uchylony
  | "DU/2003/1548" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2003/1934" => .uchylony
  | "DU/2003/199" => .uchylony
  | "DU/2003/2036" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2268" => .uchylony
  | "DU/2004/2416" => .uchylony
  | "DU/2004/2603" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/574" => .uchylony
  | "DU/2005/1066" => .uchylony
  | "DU/2005/1419" => .uchylony
  | "DU/2005/1462" => .obowiazujacy
  | "DU/2005/1606" => .uchylony
  | "DU/2005/1631" => .uchylony
  | "DU/2005/1943" => .uchylony
  | "DU/2005/2000" => .uchylony
  | "DU/2005/2258" => .obowiazujacy
  | "DU/2005/289" => .uchylony
  | "DU/2005/807" => .uchylony
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1218" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/1585" => .uchylony
  | "DU/2006/377" => .obowiazujacy
  | "DU/2006/673" => .uchylony
  | "DU/2006/674" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/790" => .obowiazujacy
  | "DU/2006/851" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1959/62"⟩, ⟨20, "DU/1980/18"⟩, ⟨23, "DU/1981/122"⟩, ⟨24, "DU/1982/19"⟩, ⟨35, "DU/1982/214"⟩, ⟨37, "DU/1982/230"⟩, ⟨41, "DU/2006/708"⟩, ⟨41, "DU/1983/173"⟩, ⟨50, "DU/1985/49"⟩, ⟨53, "DU/1991/131"⟩, ⟨63, "DU/1993/154"⟩, ⟨63, "DU/1995/731"⟩, ⟨63, "DU/2003/2036"⟩, ⟨68, "DU/2005/1462"⟩, ⟨68, "DU/1995/713"⟩, ⟨71, "DU/1995/654"⟩, ⟨76, "DU/1996/42"⟩, ⟨77, "DU/1996/492"⟩, ⟨80, "DU/2006/790"⟩, ⟨80, "DU/2006/1410"⟩, ⟨80, "DU/1997/152"⟩, ⟨83, "DU/1997/661"⟩, ⟨83, "DU/1997/1041"⟩, ⟨83, "DU/1998/1115"⟩, ⟨84, "DU/1997/539"⟩, ⟨87, "DU/1997/741"⟩, ⟨88, "DU/2004/2703"⟩, ⟨88, "DU/2005/1462"⟩, ⟨88, "DU/1997/884"⟩, ⟨89, "DU/1997/943"⟩, ⟨90, "DU/1998/717"⟩, ⟨91, "DU/1998/887"⟩, ⟨109, "DU/1999/412"⟩, ⟨109, "DU/2002/1271"⟩, ⟨109, "DU/2003/717"⟩, ⟨110, "DU/1999/932"⟩, ⟨115, "DU/1999/1256"⟩, ⟨116, "DU/2000/718"⟩, ⟨117, "DU/2001/1189"⟩, ⟨126, "DU/2003/789"⟩, ⟨136, "DU/2004/386"⟩, ⟨142, "DU/2006/1225"⟩, ⟨144, "DU/2005/2258"⟩, ⟨144, "DU/2006/377"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/295"⟩, ⟨16, "DU/2004/2416"⟩, ⟨16, "DU/1967/220"⟩, ⟨20, "DU/2005/2000"⟩, ⟨23, "DU/2002/981"⟩, ⟨24, "DU/2006/674"⟩, ⟨24, "DU/2006/1218"⟩, ⟨35, "DU/2001/953"⟩, ⟨36, "DU/2002/109"⟩, ⟨36, "DU/1982/228"⟩, ⟨37, "DU/2002/1231"⟩, ⟨41, "DU/2006/673"⟩, ⟨41, "DU/2006/1217"⟩, ⟨50, "DU/2006/851"⟩, ⟨53, "DU/2003/1502"⟩, ⟨54, "DU/1991/408"⟩, ⟨68, "DU/2005/1066"⟩, ⟨71, "DU/2000/1070"⟩, ⟨77, "DU/2003/199"⟩, ⟨80, "DU/2005/1943"⟩, ⟨87, "DU/2004/2603"⟩, ⟨88, "DU/2004/2268"⟩, ⟨89, "DU/2003/1548"⟩, ⟨107, "DU/1998/1121"⟩, ⟨108, "DU/2005/1631"⟩, ⟨108, "DU/1999/95"⟩, ⟨109, "DU/2002/984"⟩, ⟨116, "DU/2005/1606"⟩, ⟨117, "DU/2006/1585"⟩, ⟨118, "DU/2001/1403"⟩, ⟨121, "DU/2001/1384"⟩, ⟨130, "DU/2003/1750"⟩, ⟨134, "DU/2003/1934"⟩, ⟨135, "DU/2004/574"⟩, ⟨135, "DU/2005/807"⟩, ⟨137, "DU/2004/1800"⟩, ⟨142, "DU/2005/289"⟩, ⟨143, "DU/2005/1419"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1600

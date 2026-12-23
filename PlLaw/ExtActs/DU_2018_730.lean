import PlLaw.Ext

/-! DU/2018/730: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_730
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/548" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/319" => .uchylony
  | "DU/2018/729" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/729"⟩, ⟨3, "DU/1964/296"⟩, ⟨12, "DU/1990/179"⟩, ⟨22, "DU/1990/462"⟩, ⟨34, "DU/1991/236"⟩, ⟨35, "DU/1991/400"⟩, ⟨43, "DU/1992/450"⟩, ⟨44, "DU/1994/36"⟩, ⟨49, "DU/1994/214"⟩, ⟨81, "DU/1997/555"⟩, ⟨84, "DU/1997/934"⟩, ⟨85, "DU/1997/1080"⟩, ⟨86, "DU/1998/887"⟩, ⟨90, "DU/1998/1118"⟩, ⟨98, "DU/1999/548"⟩, ⟨101, "DU/1999/549"⟩, ⟨105, "DU/1999/1255"⟩, ⟨106, "DU/2000/580"⟩, ⟨113, "DU/2001/1189"⟩, ⟨114, "DU/2002/676"⟩, ⟨121, "DU/2003/2255"⟩, ⟨125, "DU/2004/2135"⟩, ⟨131, "DU/2006/708"⟩, ⟨132, "DU/2006/710"⟩, ⟨136, "DU/2006/1592"⟩, ⟨139, "DU/2010/523"⟩, ⟨140, "DU/2010/530"⟩, ⟨141, "DU/2010/1131"⟩, ⟨142, "DU/2010/1427"⟩, ⟨143, "DU/2011/1203"⟩, ⟨144, "DU/2013/628"⟩, ⟨147, "DU/2014/616"⟩, ⟨159, "DU/2014/1822"⟩, ⟨189, "DU/2016/904"⟩, ⟨190, "DU/2018/138"⟩, ⟨211, "DU/2019/303"⟩, ⟨212, "DU/2019/1622"⟩, ⟨218, "DU/2018/729"⟩, ⟨222, "DU/2018/729"⟩, ⟨228, "DU/1974/141"⟩, ⟨229, "DU/1974/141"⟩, ⟨230, "DU/1991/234"⟩, ⟨232, "DU/2018/729"⟩, ⟨236, "DU/2018/729"⟩, ⟨237, "DU/2018/729"⟩, ⟨237, "DU/1994/214"⟩, ⟨239, "DU/2018/729"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨107, "DU/2001/679"⟩, ⟨122, "DU/2004/1001"⟩, ⟨130, "DU/2005/1365"⟩, ⟨210, "DU/2018/319"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_730

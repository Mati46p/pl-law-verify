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
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/1199" => .obowiazujacy
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2015/1881" => .uchylony
  | "DU/2016/2217" => .uchylony
  | "DU/2016/904" => .obowiazujacy
  | "DU/2017/1065" => .uchylony
  | "DU/2017/1120" => .uchylony
  | "DU/2017/1204" => .uchylony
  | "DU/2017/1321" => .obowiazujacy
  | "DU/2017/1383" => .uchylony
  | "DU/2017/1386" => .obowiazujacy
  | "DU/2017/1464" => .uchylony
  | "DU/2017/1475" => .obowiazujacy
  | "DU/2017/1567" => .obowiazujacy
  | "DU/2017/1778" => .uchylony
  | "DU/2017/1839" => .uchylony
  | "DU/2017/1904" => .uchylony
  | "DU/2017/1920" => .uchylony
  | "DU/2017/1938" => .uchylony
  | "DU/2017/1952" => .uchylony
  | "DU/2017/1993" => .uchylony
  | "DU/2017/2067" => .uchylony
  | "DU/2017/2120" => .obowiazujacy
  | "DU/2017/2183" => .uchylony
  | "DU/2017/2186" => .uchylony
  | "DU/2017/2201" => .obowiazujacy
  | "DU/2017/2225" => .uchylony
  | "DU/2017/2365" => .uchylony
  | "DU/2017/2405" => .obowiazujacy
  | "DU/2017/290" => .uchylony
  | "DU/2017/631" => .uchylony
  | "DU/2017/657" => .uchylony
  | "DU/2017/678" => .uchylony
  | "DU/2017/861" => .uchylony
  | "DU/2017/870" => .uchylony
  | "DU/2018/106" => .obowiazujacy
  | "DU/2018/107" => .obowiazujacy
  | "DU/2018/108" => .uchylony
  | "DU/2018/132" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/155" => .uchylony
  | "DU/2018/201" => .obowiazujacy
  | "DU/2018/305" => .obowiazujacy
  | "DU/2018/319" => .uchylony
  | "DU/2018/357" => .obowiazujacy
  | "DU/2018/373" => .uchylony
  | "DU/2018/388" => .uchylony
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/399" => .uchylony
  | "DU/2018/4" => .obowiazujacy
  | "DU/2018/400" => .uchylony
  | "DU/2018/416" => .obowiazujacy
  | "DU/2018/424" => .uchylony
  | "DU/2018/431" => .obowiazujacy
  | "DU/2018/452" => .uchylony
  | "DU/2018/470" => .uchylony
  | "DU/2018/481" => .uchylony
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/538" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/651" => .obowiazujacy
  | "DU/2018/696" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2018/729"⟩, ⟨5, "DU/1964/296"⟩, ⟨14, "DU/2017/2405"⟩, ⟨14, "DU/2018/106"⟩, ⟨14, "DU/2018/138"⟩, ⟨14, "DU/2018/416"⟩, ⟨14, "DU/2018/650"⟩, ⟨14, "DU/1990/179"⟩, ⟨23, "DU/2017/2405"⟩, ⟨23, "DU/2018/106"⟩, ⟨23, "DU/2018/138"⟩, ⟨23, "DU/2018/650"⟩, ⟨23, "DU/1990/462"⟩, ⟨35, "DU/1991/236"⟩, ⟨36, "DU/2017/1321"⟩, ⟨36, "DU/2017/1567"⟩, ⟨36, "DU/2018/106"⟩, ⟨36, "DU/2018/138"⟩, ⟨36, "DU/2018/650"⟩, ⟨36, "DU/1991/400"⟩, ⟨44, "DU/1992/450"⟩, ⟨45, "DU/2018/138"⟩, ⟨45, "DU/1994/36"⟩, ⟨50, "DU/2018/138"⟩, ⟨50, "DU/1994/214"⟩, ⟨81, "DU/2017/2405"⟩, ⟨81, "DU/2018/5"⟩, ⟨81, "DU/2018/106"⟩, ⟨81, "DU/2018/138"⟩, ⟨81, "DU/2018/201"⟩, ⟨81, "DU/1997/555"⟩, ⟨84, "DU/2017/1321"⟩, ⟨84, "DU/2018/138"⟩, ⟨84, "DU/1997/934"⟩, ⟨85, "DU/2018/138"⟩, ⟨85, "DU/1997/1080"⟩, ⟨86, "DU/1998/887"⟩, ⟨90, "DU/2017/1386"⟩, ⟨90, "DU/2017/2120"⟩, ⟨90, "DU/2018/138"⟩, ⟨90, "DU/2018/357"⟩, ⟨90, "DU/1998/1118"⟩, ⟨98, "DU/1999/548"⟩, ⟨101, "DU/2018/106"⟩, ⟨101, "DU/2018/138"⟩, ⟨101, "DU/2018/651"⟩, ⟨101, "DU/1999/549"⟩, ⟨105, "DU/1999/1255"⟩, ⟨106, "DU/2017/1475"⟩, ⟨106, "DU/2018/106"⟩, ⟨106, "DU/2018/138"⟩, ⟨106, "DU/2018/398"⟩, ⟨106, "DU/2018/431"⟩, ⟨106, "DU/2000/580"⟩, ⟨107, "DU/2018/138"⟩, ⟨107, "DU/2018/398"⟩, ⟨107, "DU/2018/650"⟩, ⟨113, "DU/2001/1189"⟩, ⟨114, "DU/2017/2405"⟩, ⟨114, "DU/2018/138"⟩, ⟨114, "DU/2018/650"⟩, ⟨114, "DU/2018/723"⟩, ⟨114, "DU/2002/676"⟩, ⟨121, "DU/2018/107"⟩, ⟨121, "DU/2018/138"⟩, ⟨121, "DU/2018/650"⟩, ⟨121, "DU/2003/2255"⟩, ⟨125, "DU/2004/2135"⟩, ⟨130, "DU/2017/2201"⟩, ⟨130, "DU/2018/138"⟩, ⟨130, "DU/2018/398"⟩, ⟨130, "DU/2018/650"⟩, ⟨131, "DU/2017/2405"⟩, ⟨131, "DU/2018/138"⟩, ⟨131, "DU/2018/650"⟩, ⟨131, "DU/2006/708"⟩, ⟨132, "DU/2017/1321"⟩, ⟨132, "DU/2018/138"⟩, ⟨132, "DU/2006/710"⟩, ⟨136, "DU/2018/538"⟩, ⟨136, "DU/2018/650"⟩, ⟨136, "DU/2018/651"⟩, ⟨136, "DU/2006/1592"⟩, ⟨139, "DU/2017/1321"⟩, ⟨139, "DU/2018/138"⟩, ⟨139, "DU/2010/523"⟩, ⟨140, "DU/2018/650"⟩, ⟨140, "DU/2018/723"⟩, ⟨140, "DU/2010/530"⟩, ⟨141, "DU/2010/1131"⟩, ⟨142, "DU/2017/2286"⟩, ⟨142, "DU/2018/138"⟩, ⟨142, "DU/2018/696"⟩, ⟨142, "DU/2010/1427"⟩, ⟨143, "DU/2018/106"⟩, ⟨143, "DU/2018/138"⟩, ⟨143, "DU/2013/628"⟩, ⟨146, "DU/2014/616"⟩, ⟨146, "DU/2014/1199"⟩, ⟨146, "DU/2017/1321"⟩, ⟨146, "DU/2018/106"⟩, ⟨146, "DU/2018/138"⟩, ⟨158, "DU/2014/1822"⟩, ⟨187, "DU/2018/650"⟩, ⟨187, "DU/2016/904"⟩, ⟨188, "DU/2018/138"⟩, ⟨188, "DU/2018/650"⟩, ⟨215, "DU/2018/729"⟩, ⟨219, "DU/2018/729"⟩, ⟨225, "DU/2018/4"⟩, ⟨225, "DU/2018/138"⟩, ⟨225, "DU/2018/305"⟩, ⟨225, "DU/2018/357"⟩, ⟨225, "DU/1974/141"⟩, ⟨226, "DU/1974/141"⟩, ⟨227, "DU/1991/234"⟩, ⟨229, "DU/2018/729"⟩, ⟨233, "DU/2018/729"⟩, ⟨234, "DU/2018/729"⟩, ⟨234, "DU/1994/214"⟩, ⟨236, "DU/2018/729"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2018/155"⟩, ⟨14, "DU/2017/2067"⟩, ⟨23, "DU/2017/2365"⟩, ⟨35, "DU/2018/399"⟩, ⟨36, "DU/2017/1204"⟩, ⟨44, "DU/2018/400"⟩, ⟨45, "DU/2017/2225"⟩, ⟨50, "DU/2018/132"⟩, ⟨81, "DU/2017/1904"⟩, ⟨84, "DU/2017/870"⟩, ⟨85, "DU/2016/2217"⟩, ⟨86, "DU/2017/1778"⟩, ⟨90, "DU/2017/1383"⟩, ⟨98, "DU/2018/388"⟩, ⟨101, "DU/2017/1839"⟩, ⟨105, "DU/2018/373"⟩, ⟨106, "DU/2017/678"⟩, ⟨107, "DU/2017/290"⟩, ⟨107, "DU/2001/679"⟩, ⟨113, "DU/2018/424"⟩, ⟨114, "DU/2017/1920"⟩, ⟨121, "DU/2017/1952"⟩, ⟨122, "DU/2017/1065"⟩, ⟨122, "DU/2004/1001"⟩, ⟨125, "DU/2017/1938"⟩, ⟨130, "DU/2017/2183"⟩, ⟨130, "DU/2005/1365"⟩, ⟨131, "DU/2017/1993"⟩, ⟨132, "DU/2017/861"⟩, ⟨136, "DU/2017/2186"⟩, ⟨139, "DU/2017/631"⟩, ⟨140, "DU/2018/470"⟩, ⟨141, "DU/2017/1464"⟩, ⟨142, "DU/2017/657"⟩, ⟨143, "DU/2017/1120"⟩, ⟨158, "DU/2018/481"⟩, ⟨187, "DU/2018/452"⟩, ⟨208, "DU/2018/319"⟩, ⟨225, "DU/2018/108"⟩, ⟨227, "DU/2015/1881"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_730

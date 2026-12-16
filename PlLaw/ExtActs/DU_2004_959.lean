import PlLaw.Ext

/-! DU/2004/959: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_959
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1990/385" => .uchylony
  | "DU/1991/258" => .uchylony
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/398" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/592" => .uchylony
  | "DU/1994/83" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1995/485" => .uchylony
  | "DU/1996/113" => .uchylony
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/628" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2000/271" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/855" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2001/1050" => .uchylony
  | "DU/2001/1081" => .uchylony
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1188" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2001/1352" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1384" => .uchylony
  | "DU/2001/1402" => .obowiazujacy
  | "DU/2001/1409" => .uchylony
  | "DU/2001/1450" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/20" => .uchylony
  | "DU/2001/23" => .uchylony
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/477" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/634" => .uchylony
  | "DU/2001/638" => .uchylony
  | "DU/2001/639" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2001/954" => .uchylony
  | "DU/2002/1063" => .uchylony
  | "DU/2002/1068" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1176" => .uchylony
  | "DU/2002/1180" => .uchylony
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1361" => .uchylony
  | "DU/2002/1385" => .uchylony
  | "DU/2002/1671" => .uchylony
  | "DU/2002/2059" => .uchylony
  | "DU/2002/556" => .obowiazujacy
  | "DU/2002/655" => .uchylony
  | "DU/2002/675" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2003/1154" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1188" => .uchylony
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/1299" => .uchylony
  | "DU/2003/1323" => .uchylony
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2003/1663" => .obowiazujacy
  | "DU/2003/1864" => .obowiazujacy
  | "DU/2003/2020" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/391" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/291" => .uchylony
  | "DU/2004/292" => .uchylony
  | "DU/2004/94" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨1, "DU/1966/151"⟩, ⟨2, "DU/1974/141"⟩, ⟨3, "DU/1982/19"⟩, ⟨5, "DU/1991/31"⟩, ⟨7, "DU/1991/351"⟩, ⟨8, "DU/1993/211"⟩, ⟨15, "DU/1994/83"⟩, ⟨16, "DU/1994/398"⟩, ⟨17, "DU/1994/591"⟩, ⟨22, "DU/1995/243"⟩, ⟨24, "DU/1996/622"⟩, ⟨25, "DU/1997/348"⟩, ⟨31, "DU/1997/628"⟩, ⟨34, "DU/1997/769"⟩, ⟨36, "DU/1997/724"⟩, ⟨37, "DU/1997/740"⟩, ⟨38, "DU/1997/776"⟩, ⟨49, "DU/1997/934"⟩, ⟨50, "DU/1997/939"⟩, ⟨53, "DU/1997/884"⟩, ⟨54, "DU/1997/943"⟩, ⟨57, "DU/1999/549"⟩, ⟨60, "DU/2000/718"⟩, ⟨63, "DU/2000/948"⟩, ⟨66, "DU/2001/18"⟩, ⟨70, "DU/2000/1314"⟩, ⟨70, "DU/1964/296"⟩, ⟨72, "DU/2000/1320"⟩, ⟨73, "DU/2000/1321"⟩, ⟨76, "DU/2001/43"⟩, ⟨79, "DU/2001/44"⟩, ⟨110, "DU/2001/627"⟩, ⟨145, "DU/2001/639"⟩, ⟨165, "DU/2001/747"⟩, ⟨166, "DU/2001/761"⟩, ⟨174, "DU/2001/811"⟩, ⟨196, "DU/2001/1402"⟩, ⟨200, "DU/2001/1351"⟩, ⟨201, "DU/2001/1371"⟩, ⟨230, "DU/2002/556"⟩, ⟨250, "DU/2002/1112"⟩, ⟨357, "DU/2002/1068"⟩, ⟨358, "DU/2002/1069"⟩, ⟨367, "DU/2002/1204"⟩, ⟨384, "DU/2002/1360"⟩, ⟨389, "DU/2002/1662"⟩, ⟨403, "DU/2003/535"⟩, ⟨421, "DU/2003/844"⟩, ⟨422, "DU/2003/789"⟩, ⟨455, "DU/2003/1152"⟩, ⟨469, "DU/2003/1153"⟩, ⟨481, "DU/2003/1176"⟩, ⟨521, "DU/2003/1268"⟩, ⟨522, "DU/2003/1608"⟩, ⟨523, "DU/2003/1568"⟩, ⟨524, "DU/2003/1663"⟩, ⟨525, "DU/2003/1864"⟩, ⟨537, "DU/2003/2020"⟩, ⟨579, "DU/2003/2221"⟩, ⟨632, "DU/2001/1371"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/1990/385"⟩, ⟨6, "DU/1991/258"⟩, ⟨9, "DU/1994/2"⟩, ⟨10, "DU/1994/96"⟩, ⟨18, "DU/1994/592"⟩, ⟨19, "DU/1995/1"⟩, ⟨23, "DU/1996/113"⟩, ⟨32, "DU/1997/590"⟩, ⟨35, "DU/1997/754"⟩, ⟨58, "DU/2000/271"⟩, ⟨59, "DU/2000/855"⟩, ⟨64, "DU/2000/960"⟩, ⟨67, "DU/2001/20"⟩, ⟨71, "DU/2000/1319"⟩, ⟨89, "DU/2001/84"⟩, ⟨97, "DU/2001/954"⟩, ⟨114, "DU/2001/628"⟩, ⟨118, "DU/2001/634"⟩, ⟨144, "DU/2001/638"⟩, ⟨167, "DU/2001/679"⟩, ⟨181, "DU/2001/1050"⟩, ⟨184, "DU/2001/1229"⟩, ⟨190, "DU/2001/1081"⟩, ⟨191, "DU/2001/1083"⟩, ⟨223, "DU/2001/1384"⟩, ⟨226, "DU/2001/1409"⟩, ⟨227, "DU/2001/1450"⟩, ⟨231, "DU/2002/675"⟩, ⟨239, "DU/2002/655"⟩, ⟨370, "DU/2002/1176"⟩, ⟨373, "DU/2002/1180"⟩, ⟨385, "DU/2002/1361"⟩, ⟨386, "DU/2002/1385"⟩, ⟨390, "DU/2002/1671"⟩, ⟨391, "DU/2002/2059"⟩, ⟨400, "DU/2003/391"⟩, ⟨426, "DU/2003/1151"⟩, ⟨470, "DU/2003/1154"⟩, ⟨475, "DU/2003/1188"⟩, ⟨476, "DU/2003/1323"⟩, ⟨477, "DU/2003/1175"⟩, ⟨482, "DU/2003/1299"⟩, ⟨538, "DU/2004/94"⟩, ⟨614, "DU/2004/291"⟩, ⟨627, "DU/2004/292"⟩, ⟨630, "DU/2004/177"⟩, ⟨638, "DU/1995/485"⟩, ⟨639, "DU/2001/23"⟩, ⟨640, "DU/2001/477"⟩, ⟨641, "DU/2001/1188"⟩, ⟨642, "DU/2001/1352"⟩, ⟨643, "DU/2002/1063"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_959

import PlLaw.Ext

/-! DU/2003/774: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_774
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | "DU/1993/599" => .uchylony
  | "DU/1994/670" => .uchylony
  | "DU/1995/231" => .uchylony
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/640" => .uchylony
  | "DU/1997/1104" => .uchylony
  | "DU/1997/722" => .uchylony
  | "DU/1997/754" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1061" => .uchylony
  | "DU/1998/1076" => .uchylony
  | "DU/1998/650" => .uchylony
  | "DU/1998/905" => .obowiazujacy
  | "DU/1999/1100" => .uchylony
  | "DU/1999/499" => .uchylony
  | "DU/1999/572" => .uchylony
  | "DU/1999/596" => .uchylony
  | "DU/1999/928" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1103" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1107" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/117" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1324" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/270" => .uchylony
  | "DU/2000/271" => .uchylony
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/717" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/805" => .uchylony
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1117" => .obowiazujacy
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1150" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1197" => .obowiazujacy
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1324" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1363" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2001/143" => .obowiazujacy
  | "DU/2001/1441" => .uchylony
  | "DU/2001/1450" => .uchylony
  | "DU/2001/1509" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/580" => .uchylony
  | "DU/2001/634" => .uchylony
  | "DU/2001/639" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/764" => .uchylony
  | "DU/2001/784" => .uchylony
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/858" => .uchylony
  | "DU/2001/86" => .obowiazujacy
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/908" => .uchylony
  | "DU/2001/92" => .uchylony
  | "DU/2001/954" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/968" => .obowiazujacy
  | "DU/2001/995" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1145" => .obowiazujacy
  | "DU/2002/1146" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1182" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1272" => .uchylony
  | "DU/2002/1384" => .obowiazujacy
  | "DU/2002/1387" => .obowiazujacy
  | "DU/2002/1515" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/1800" => .obowiazujacy
  | "DU/2002/1803" => .obowiazujacy
  | "DU/2002/1824" => .obowiazujacy
  | "DU/2002/185" => .obowiazujacy
  | "DU/2002/1921" => .uchylony
  | "DU/2002/199" => .obowiazujacy
  | "DU/2002/2055" => .obowiazujacy
  | "DU/2002/2058" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/447" => .uchylony
  | "DU/2002/596" => .obowiazujacy
  | "DU/2002/655" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/715" => .obowiazujacy
  | "DU/2002/794" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/820" => .uchylony
  | "DU/2003/391" => .uchylony
  | "DU/2003/424" => .uchylony
  | "DU/2003/450" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/595" => .uchylony
  | "DU/2003/79" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/946"⟩, ⟨0, "DU/2000/117"⟩, ⟨0, "DU/2000/816"⟩, ⟨0, "DU/2002/253"⟩, ⟨105, "DU/2000/703"⟩, ⟨105, "DU/2000/816"⟩, ⟨105, "DU/2000/1104"⟩, ⟨105, "DU/2000/1228"⟩, ⟨105, "DU/2000/1324"⟩, ⟨105, "DU/2001/27"⟩, ⟨105, "DU/2001/64"⟩, ⟨105, "DU/2001/539"⟩, ⟨105, "DU/2001/961"⟩, ⟨105, "DU/2001/968"⟩, ⟨105, "DU/2001/1117"⟩, ⟨105, "DU/2001/1150"⟩, ⟨105, "DU/2001/1190"⟩, ⟨105, "DU/2001/1509"⟩, ⟨105, "DU/2002/199"⟩, ⟨105, "DU/2002/253"⟩, ⟨105, "DU/2002/676"⟩, ⟨105, "DU/2002/715"⟩, ⟨105, "DU/2002/804"⟩, ⟨105, "DU/2002/1146"⟩, ⟨105, "DU/2002/1182"⟩, ⟨105, "DU/2002/1384"⟩, ⟨105, "DU/2002/1515"⟩, ⟨105, "DU/2002/1679"⟩, ⟨105, "DU/2002/2058"⟩, ⟨105, "DU/2003/79"⟩, ⟨105, "DU/1991/350"⟩, ⟨108, "DU/1999/931"⟩, ⟨108, "DU/2000/816"⟩, ⟨108, "DU/2000/1103"⟩, ⟨108, "DU/2001/143"⟩, ⟨108, "DU/2001/877"⟩, ⟨108, "DU/2001/1189"⟩, ⟨108, "DU/2002/365"⟩, ⟨108, "DU/2002/676"⟩, ⟨108, "DU/2002/804"⟩, ⟨108, "DU/2002/1178"⟩, ⟨108, "DU/2002/1271"⟩, ⟨108, "DU/2002/1387"⟩, ⟨108, "DU/2002/1824"⟩, ⟨111, "DU/1993/127"⟩, ⟨111, "DU/1995/702"⟩, ⟨111, "DU/1997/776"⟩, ⟨111, "DU/1997/926"⟩, ⟨111, "DU/1997/943"⟩, ⟨111, "DU/1998/905"⟩, ⟨111, "DU/2001/459"⟩, ⟨111, "DU/2001/639"⟩, ⟨111, "DU/2001/1150"⟩, ⟨111, "DU/2002/185"⟩, ⟨111, "DU/2002/365"⟩, ⟨111, "DU/2002/794"⟩, ⟨111, "DU/2002/1387"⟩, ⟨111, "DU/2002/1800"⟩, ⟨111, "DU/2003/79"⟩, ⟨112, "DU/2002/2055"⟩, ⟨113, "DU/2000/136"⟩, ⟨113, "DU/2000/718"⟩, ⟨113, "DU/2000/816"⟩, ⟨113, "DU/2000/1158"⟩, ⟨113, "DU/2000/1314"⟩, ⟨113, "DU/2001/18"⟩, ⟨113, "DU/2001/43"⟩, ⟨113, "DU/2001/761"⟩, ⟨113, "DU/2001/811"⟩, ⟨113, "DU/2001/1116"⟩, ⟨113, "DU/2001/1353"⟩, ⟨113, "DU/2001/1371"⟩, ⟨113, "DU/2001/1382"⟩, ⟨113, "DU/2001/1800"⟩, ⟨113, "DU/2002/253"⟩, ⟨113, "DU/2002/365"⟩, ⟨113, "DU/2002/676"⟩, ⟨113, "DU/2002/804"⟩, ⟨113, "DU/2002/1112"⟩, ⟨113, "DU/2002/1145"⟩, ⟨113, "DU/2003/450"⟩, ⟨113, "DU/2003/592"⟩, ⟨113, "DU/1997/943"⟩, ⟨114, "DU/1999/930"⟩, ⟨114, "DU/2000/703"⟩, ⟨114, "DU/2000/717"⟩, ⟨114, "DU/2001/82"⟩, ⟨114, "DU/2001/1149"⟩, ⟨114, "DU/2002/365"⟩, ⟨114, "DU/2002/676"⟩, ⟨114, "DU/2002/804"⟩, ⟨114, "DU/2002/1178"⟩, ⟨114, "DU/2002/1803"⟩, ⟨122, "DU/2002/1204"⟩, ⟨123, "DU/2000/1041"⟩, ⟨123, "DU/2000/1158"⟩, ⟨123, "DU/2001/497"⟩, ⟨123, "DU/2001/1085"⟩, ⟨123, "DU/2001/1197"⟩, ⟨123, "DU/2001/1800"⟩, ⟨123, "DU/2002/253"⟩, ⟨123, "DU/2002/596"⟩, ⟨124, "DU/2000/1099"⟩, ⟨124, "DU/2002/1686"⟩, ⟨125, "DU/2001/86"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/650"⟩, ⟨0, "DU/1998/1014"⟩, ⟨0, "DU/1998/1061"⟩, ⟨0, "DU/2000/1216"⟩, ⟨0, "DU/2001/908"⟩, ⟨105, "DU/2000/176"⟩, ⟨105, "DU/2000/270"⟩, ⟨105, "DU/2001/764"⟩, ⟨105, "DU/2001/784"⟩, ⟨105, "DU/2001/1363"⟩, ⟨105, "DU/2003/391"⟩, ⟨105, "DU/2003/595"⟩, ⟨108, "DU/1999/572"⟩, ⟨108, "DU/2000/1216"⟩, ⟨108, "DU/1991/442"⟩, ⟨111, "DU/1993/50"⟩, ⟨111, "DU/1993/599"⟩, ⟨111, "DU/1994/670"⟩, ⟨111, "DU/1995/231"⟩, ⟨111, "DU/1996/640"⟩, ⟨111, "DU/1997/722"⟩, ⟨111, "DU/1997/1104"⟩, ⟨111, "DU/1998/1076"⟩, ⟨111, "DU/1999/499"⟩, ⟨111, "DU/1999/596"⟩, ⟨111, "DU/1999/1100"⟩, ⟨111, "DU/2000/805"⟩, ⟨111, "DU/2000/1107"⟩, ⟨111, "DU/2001/92"⟩, ⟨111, "DU/2001/580"⟩, ⟨111, "DU/2001/858"⟩, ⟨111, "DU/2001/995"⟩, ⟨111, "DU/2001/1324"⟩, ⟨111, "DU/2002/1272"⟩, ⟨112, "DU/2002/447"⟩, ⟨112, "DU/2003/424"⟩, ⟨112, "DU/1997/754"⟩, ⟨113, "DU/1999/928"⟩, ⟨113, "DU/2000/489"⟩, ⟨113, "DU/2000/550"⟩, ⟨113, "DU/2000/852"⟩, ⟨113, "DU/2001/475"⟩, ⟨113, "DU/2001/634"⟩, ⟨113, "DU/2001/954"⟩, ⟨113, "DU/2001/1207"⟩, ⟨113, "DU/2001/1229"⟩, ⟨113, "DU/2001/1441"⟩, ⟨113, "DU/2001/1450"⟩, ⟨113, "DU/2002/655"⟩, ⟨113, "DU/2002/820"⟩, ⟨113, "DU/2003/595"⟩, ⟨122, "DU/2000/271"⟩, ⟨123, "DU/2000/550"⟩, ⟨123, "DU/2002/1921"⟩, ⟨124, "DU/2003/424"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_774

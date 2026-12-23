import PlLaw.Ext

/-! DU/2017/1321: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1321
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1641" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2010/523" => .obowiazujacy
  | "DU/2014/1199" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2015/1242" => .uchylony
  | "DU/2016/1037" => .uchylony
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/1310" => .uchylony
  | "DU/2016/1518" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1643" => .uchylony
  | "DU/2016/1782" => .uchylony
  | "DU/2016/1793" => .uchylony
  | "DU/2016/1799" => .uchylony
  | "DU/2016/1807" => .obowiazujacy
  | "DU/2016/1842" => .uchylony
  | "DU/2016/1897" => .uchylony
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1955" => .obowiazujacy
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/552" => .uchylony
  | "DU/2016/603" => .uchylony
  | "DU/2016/645" => .uchylony
  | "DU/2016/708" => .uchylony
  | "DU/2016/887" => .uchylony
  | "DU/2016/904" => .obowiazujacy
  | "DU/2016/960" => .obowiazujacy
  | "DU/2016/963" => .uchylony
  | "DU/2017/1321" => .obowiazujacy
  | "DU/2017/244" => .obowiazujacy
  | "DU/2017/379" => .obowiazujacy
  | "DU/2017/38" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/624" => .obowiazujacy
  | "DU/2017/631" => .uchylony
  | "DU/2017/715" => .obowiazujacy
  | "DU/2017/768" => .obowiazujacy
  | "DU/2017/777" => .obowiazujacy
  | "DU/2017/861" => .uchylony
  | "DU/2017/870" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/2270"⟩, ⟨0, "DU/2017/38"⟩, ⟨0, "DU/2017/715"⟩, ⟨0, "DU/1994/214"⟩, ⟨35, "DU/1990/179"⟩, ⟨36, "DU/2016/1948"⟩, ⟨36, "DU/2016/1955"⟩, ⟨36, "DU/2017/60"⟩, ⟨36, "DU/2017/244"⟩, ⟨36, "DU/2017/768"⟩, ⟨36, "DU/1990/462"⟩, ⟨40, "DU/2016/960"⟩, ⟨40, "DU/2017/60"⟩, ⟨40, "DU/1991/400"⟩, ⟨46, "DU/2016/2138"⟩, ⟨46, "DU/2017/715"⟩, ⟨46, "DU/1994/36"⟩, ⟨47, "DU/1997/934"⟩, ⟨48, "DU/1998/887"⟩, ⟨60, "DU/1998/1118"⟩, ⟨65, "DU/2016/904"⟩, ⟨65, "DU/2016/960"⟩, ⟨65, "DU/2016/1250"⟩, ⟨65, "DU/2017/60"⟩, ⟨66, "DU/2016/1948"⟩, ⟨66, "DU/2016/1955"⟩, ⟨66, "DU/2017/60"⟩, ⟨66, "DU/2017/768"⟩, ⟨66, "DU/2002/676"⟩, ⟨70, "DU/2015/1442"⟩, ⟨70, "DU/2016/1807"⟩, ⟨70, "DU/2016/1948"⟩, ⟨70, "DU/2016/2255"⟩, ⟨70, "DU/2002/1673"⟩, ⟨74, "DU/2016/1579"⟩, ⟨74, "DU/2017/60"⟩, ⟨74, "DU/2017/624"⟩, ⟨74, "DU/2017/777"⟩, ⟨74, "DU/2003/2255"⟩, ⟨76, "DU/2004/2135"⟩, ⟨80, "DU/2006/710"⟩, ⟨84, "DU/2006/708"⟩, ⟨85, "DU/2010/523"⟩, ⟨88, "DU/2014/616"⟩, ⟨88, "DU/2014/1199"⟩, ⟨102, "DU/2016/1947"⟩, ⟨123, "DU/2016/2270"⟩, ⟨123, "DU/2017/38"⟩, ⟨123, "DU/2017/715"⟩, ⟨123, "DU/2017/1321"⟩, ⟨123, "DU/1994/214"⟩, ⟨124, "DU/2016/1947"⟩, ⟨124, "DU/2016/1948"⟩, ⟨124, "DU/1994/214"⟩, ⟨135, "DU/2016/1948"⟩, ⟨135, "DU/2016/2255"⟩, ⟨135, "DU/2017/379"⟩, ⟨143, "DU/1998/887"⟩, ⟨144, "DU/2016/1947"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/708"⟩, ⟨35, "DU/2016/1782"⟩, ⟨36, "DU/2016/1643"⟩, ⟨40, "DU/2016/603"⟩, ⟨46, "DU/2016/1037"⟩, ⟨47, "DU/2017/870"⟩, ⟨48, "DU/2016/963"⟩, ⟨60, "DU/2016/887"⟩, ⟨65, "DU/2016/552"⟩, ⟨65, "DU/2001/298"⟩, ⟨66, "DU/2016/1897"⟩, ⟨70, "DU/2015/1242"⟩, ⟨74, "DU/2016/1518"⟩, ⟨75, "DU/2016/645"⟩, ⟨75, "DU/2004/1001"⟩, ⟨76, "DU/2016/1793"⟩, ⟨79, "DU/2016/1842"⟩, ⟨79, "DU/2005/1365"⟩, ⟨80, "DU/2017/861"⟩, ⟨84, "DU/2016/1310"⟩, ⟨85, "DU/2017/631"⟩, ⟨123, "DU/2016/708"⟩, ⟨124, "DU/2004/1641"⟩, ⟨124, "DU/2016/1799"⟩, ⟨124, "DU/1999/802"⟩, ⟨124, "DU/2009/1323"⟩, ⟨133, "DU/1999/802"⟩, ⟨136, "DU/1999/802"⟩, ⟨143, "DU/2016/963"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1321

import PlLaw.Ext

/-! DU/2016/960: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_960
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1996/55" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/2052" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1965" => .uchylony
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2009/817" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/673" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2012/742" => .obowiazujacy
  | "DU/2013/499" => .uchylony
  | "DU/2013/757" => .uchylony
  | "DU/2013/947" => .uchylony
  | "DU/2014/1384" => .uchylony
  | "DU/2014/1402" => .uchylony
  | "DU/2014/1411" => .uchylony
  | "DU/2014/1414" => .uchylony
  | "DU/2014/1491" => .obowiazujacy
  | "DU/2014/1502" => .uchylony
  | "DU/2015/1066" => .obowiazujacy
  | "DU/2015/1087" => .obowiazujacy
  | "DU/2015/126" => .uchylony
  | "DU/2015/133" => .uchylony
  | "DU/2015/1633" => .obowiazujacy
  | "DU/2015/1735" => .obowiazujacy
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2015/1929" => .uchylony
  | "DU/2015/1991" => .obowiazujacy
  | "DU/2015/2023" => .obowiazujacy
  | "DU/2015/2199" => .uchylony
  | "DU/2015/298" => .uchylony
  | "DU/2015/355" => .uchylony
  | "DU/2015/464" => .uchylony
  | "DU/2015/581" => .uchylony
  | "DU/2015/584" => .uchylony
  | "DU/2015/618" => .uchylony
  | "DU/2015/788" => .obowiazujacy
  | "DU/2016/147" => .obowiazujacy
  | "DU/2016/186" => .uchylony
  | "DU/2016/372" => .uchylony
  | "DU/2016/437" => .obowiazujacy
  | "DU/2016/546" => .uchylony
  | "DU/2016/552" => .uchylony
  | "DU/2016/573" => .uchylony
  | "DU/2016/603" => .uchylony
  | "DU/2016/65" => .obowiazujacy
  | "DU/2016/710" => .uchylony
  | "DU/2016/713" => .uchylony
  | "DU/2016/740" => .uchylony
  | "DU/2016/823" => .obowiazujacy
  | "DU/2016/846" => .obowiazujacy
  | "DU/2016/879" => .uchylony
  | "DU/2016/904" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/654"⟩, ⟨84, "DU/1974/141"⟩, ⟨89, "DU/2009/817"⟩, ⟨89, "DU/2010/673"⟩, ⟨89, "DU/2011/654"⟩, ⟨89, "DU/1989/155"⟩, ⟨90, "DU/1990/179"⟩, ⟨91, "DU/1990/462"⟩, ⟨92, "DU/1991/400"⟩, ⟨93, "DU/1994/535"⟩, ⟨96, "DU/2015/1916"⟩, ⟨96, "DU/1996/55"⟩, ⟨97, "DU/2015/1633"⟩, ⟨97, "DU/2015/1893"⟩, ⟨97, "DU/2015/1991"⟩, ⟨97, "DU/2016/65"⟩, ⟨97, "DU/1997/152"⟩, ⟨98, "DU/1997/43"⟩, ⟨99, "DU/1999/636"⟩, ⟨100, "DU/2016/904"⟩, ⟨101, "DU/2014/1491"⟩, ⟨101, "DU/2015/1087"⟩, ⟨101, "DU/2015/1893"⟩, ⟨101, "DU/2015/1991"⟩, ⟨101, "DU/2016/65"⟩, ⟨104, "DU/2001/1070"⟩, ⟨105, "DU/2001/1381"⟩, ⟨106, "DU/2015/2023"⟩, ⟨106, "DU/2016/147"⟩, ⟨106, "DU/2016/437"⟩, ⟨106, "DU/2016/904"⟩, ⟨106, "DU/2002/676"⟩, ⟨109, "DU/2016/846"⟩, ⟨109, "DU/2004/535"⟩, ⟨111, "DU/2004/2135"⟩, ⟨118, "DU/2016/904"⟩, ⟨118, "DU/2006/710"⟩, ⟨119, "DU/2006/708"⟩, ⟨120, "DU/2006/1410"⟩, ⟨121, "DU/2009/419"⟩, ⟨122, "DU/2016/823"⟩, ⟨122, "DU/2009/417"⟩, ⟨128, "DU/2008/1570"⟩, ⟨129, "DU/2016/904"⟩, ⟨129, "DU/2010/523"⟩, ⟨130, "DU/2012/742"⟩, ⟨131, "DU/2015/788"⟩, ⟨132, "DU/2015/1066"⟩, ⟨132, "DU/2015/1735"⟩, ⟨135, "DU/2015/1087"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/618"⟩, ⟨84, "DU/2014/1502"⟩, ⟨89, "DU/2005/1965"⟩, ⟨90, "DU/2015/355"⟩, ⟨91, "DU/2014/1402"⟩, ⟨92, "DU/2016/603"⟩, ⟨93, "DU/2016/546"⟩, ⟨96, "DU/2015/298"⟩, ⟨97, "DU/2015/464"⟩, ⟨97, "DU/2015/2199"⟩, ⟨98, "DU/2016/573"⟩, ⟨99, "DU/2016/372"⟩, ⟨100, "DU/2016/552"⟩, ⟨100, "DU/2001/298"⟩, ⟨101, "DU/2014/1384"⟩, ⟨101, "DU/2001/1083"⟩, ⟨104, "DU/2015/133"⟩, ⟨105, "DU/2008/271"⟩, ⟨106, "DU/2015/1929"⟩, ⟨107, "DU/2013/499"⟩, ⟨107, "DU/2002/2052"⟩, ⟨108, "DU/2014/1414"⟩, ⟨108, "DU/2003/1750"⟩, ⟨109, "DU/2016/710"⟩, ⟨110, "DU/2015/584"⟩, ⟨110, "DU/2004/1807"⟩, ⟨111, "DU/2015/581"⟩, ⟨117, "DU/2016/879"⟩, ⟨118, "DU/2016/740"⟩, ⟨119, "DU/2014/1411"⟩, ⟨120, "DU/2013/757"⟩, ⟨121, "DU/2015/126"⟩, ⟨122, "DU/2016/186"⟩, ⟨128, "DU/2013/947"⟩, ⟨129, "DU/2016/713"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_960

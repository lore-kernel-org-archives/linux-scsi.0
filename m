Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983952;
	b=ec+T2Ecj2uMYqNg5DbnPOlnpfGdQse3kNP9u71KMvV0tNosuGFfZhd/ZeuvbwckTDRSg
	 kg7aZoFs2nGO92Rl/nCRMhbR0DlIUQAPwh5sGLGZexLmQji+6815OINHTHg/08MhtW1Jf
	 LUTxxrxcQi7kWNT4CdUMw5FCwLCiACI5nGmdb7B0JHz6BZ0IwLf6GKNq+/ba18NXaT8V/
	 YUJDlacEY5Av8vZW1JG5KsUm/K3q8JUCBjWUV3pQiv0q7xzsHbQuRC2/tZ+c4X6NFSDb0
	 jZ/ZGWXNiZhVA+BwxMwd6eDbCtYpQ/2sw6mr1PbPSYlNrhU5nJ421g72I2/fkYYLNAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+pszGN47Y2+sYnf+SnybjkyIXudKgXsQ/sEzjklLLsc=;
	b=hBS5GYTkr5EP064NCqBBNP9m1SKqI9gxxlnZiAWZ8rAMKIbrY0nP3IWm25XK1u3FjndG
	 bEX+fXnwUajQ2MWXW+4v79vRk+qjG4S48YzE2qusZdwLMBuLa0VQrL0NTJeuUeGrbm5lC
	 xW828MYk0Q10XULqLfCqu4nzJuCfZfJyNvtdy2EJQCcXkkEs/VERZUJQ866mPyorNbRXa
	 QwxtjWmrzX8q31UHAapSr28LcvMEtGto4/Z0yvLdk/myXybExaRiPxv/khb11OeLdlRMN
	 C3LdVMvrHtvgXtqnVanBbzFK7FxJvXXdA8Ty4eO9/6i5/kSxym8CpZ3b3jOGPRMIeOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxQtLLAS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC245606A31A;
	Tue, 22 Dec 2026 23:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxQtLLAS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 493541F000D9;
	Tue, 22 Dec 2026 23:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983952;
	bh=+pszGN47Y2+sYnf+SnybjkyIXudKgXsQ/sEzjklLLsc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AxQtLLASqOa5g+F0CY3SYzv9JcVVtl8F8gc2iir/+5nFvpHGx4yc0IY1gkJ39B1Ne
	 rUHqtQ+mmpFm2tpPN+8tQ8eT0jnZtZK36cmpkZnhoSxAH7CBqgIQ2wnXnq8Qo0Abvv
	 fbTidDEXDECCZg/ID0g1DRN+HCHJ+Wjl6r5cg+a6NKY/QclFQOy79aLTyCX/e5+XpU
	 KRa3NrMBZQ2r7Jd+mLfb0+q+LDBIRAbfPwHVsmckjsAKwUC1DHw1Q7ZH1EUF96rcUW
	 kJ9cu7wYOUGZNzUiDv/+b2VVw837d2ZL+W+IhyJ1Cwz515u7XoSS91PfOaEHUEh/KA
	 UgvLAe9nZMsAw==
Message-ID: <sashiko-outbox-285159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] scsi: target: core: Reject malformed ISIDs in
 iSCSI TransportIDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ciro Iriarte" <ciro.iriarte+software@gmail.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <c9e3ead8-5f3c-44ea-aad7-a54ee0913b5c@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
 <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
 <c9e3ead8-5f3c-44ea-aad7-a54ee0913b5c@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 23:59:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] scsi: target: missing Fixes trailer for commit c66ac9db8d4a
- [Low] scsi: target: unused linux/ctype.h include in
  target_core_fabric_lib.c
--

commit 1e830f8226b582e4038bf9307d68398182248b2f
Author: Ciro Iriarte <ciro.iriarte+software@gmail.com>

> scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs
>
> iscsi_parse_pr_out_transport_id() accepts a format 01b iSCSI TransportID
> as long as at least eight bytes and a NUL follow the ",i,0x" separator.
> It does not look at the ISID itself, so an empty ISID (a NUL right after
> the separator) or one that is not twelve hex digits is accepted. The
> registration that SPEC_I_PT or REGISTER AND MOVE then creates has
> isid_present_at_reg set and a binary ISID that target_isid_to_bin() makes
> up from the text: zero for an empty ISID, and for other malformed text a
> value that no iSCSI session reports.
>
> The field carries the hexadecimal digits converted from the binary iSCSI
> initiator session identifier (T10 03-203r2, the TransportID update for
> SPC-3), and the ISID is six bytes (RFC 7143, section 11.12.5). Twelve
> digits is the form that preserves all six bytes, the one in which
> lio_sess_get_initiator_sid() reports the ISID of a session and
> iscsi_get_pr_transport_id() returns it in READ FULL STATUS, and since
> commit fb8fd1da808f ("scsi: target: core: Compare all six ISID bytes
> when identifying a nexus") the only form that can match a session.
> Reject any other ISID, so that the command fails with INVALID FIELD IN
> PARAMETER LIST as for the other malformed TransportIDs.
>
> The parameter list can change while it is parsed: vhost-scsi maps guest
> pages into it. The parser so far returned a pointer into it, lower-cased
> the ISID there, and the callers later read it as a C string. Take the
> ISID length from the NUL that memchr() finds, decode the twelve digits
> once, and return the ISID as text rebuilt from the decoded bytes in a
> buffer that the caller provides. The registration code receives the same
> lower-case text as before, and the REGISTER AND MOVE ISID no longer
> aliases the mapped parameter list. Registrations restored from APTPL
> metadata do not go through this parser and are not affected.
>
> Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>

[Severity: Low]
This fixes unvalidated ISID parsing and the raw buffer pointer return in
iscsi_parse_pr_out_transport_id().  Should this include:

  Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")

> diff --git a/drivers/target/target_core_fabric_lib.c b/drivers/target/tar=
get_core_fabric_lib.c
> index ccfeba64518c2..a74add8bc9f6a 100644
> --- a/drivers/target/target_core_fabric_lib.c
> +++ b/drivers/target/target_core_fabric_lib.c

[ ... ]

> @@ -372,41 +373,24 @@ static bool iscsi_parse_pr_out_transport_id(

[ ... ]

> -			if (isdigit(*p)) {
> -				p++;
> -				continue;
> -			}
> -			*p =3D tolower(*p);
> -			p++;
> -		}
> +		snprintf(isid_str, PR_REG_ISID_LEN, "%*phN", (int)sizeof(isid), isid);

[Severity: Low]
With isdigit() and tolower() removed here, #include <linux/ctype.h> in
drivers/target/target_core_fabric_lib.c is no longer used and can be
dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/5813530f-317e-4164-=
b85d-9e03d36290b3@gmail.com?part=3D4

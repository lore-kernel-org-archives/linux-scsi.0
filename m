Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923880;
	b=b6L/wpc+9k2hHCQEazkYKUM21G0qsNiEZXVDZmR5pMxfRS1d82gZz6flU3L+5b6i1bwI
	 mvQhQWLbsNmiXQltvf2eovVvG2SEjiOW2Gdgq8iyQWN0wVnGLGwRS/5CQ6FVOMnAf4G7A
	 F5DAqvDxMQdFKzmPNVZ2A4jmFuS/C969ei9yo7cgPSYBctXAhIyXP3zR7brB+ZRq43ogK
	 qqniJSdisBA9OQuXkDGjnVv3XSYSZ96priEhtoIFdhU3RFgnZdbbAiHmI6R4m9uJQJ6T8
	 NvYezOKVDyHY+dJkhjZCul/dsgk9UBEGNgMUuuB9iH5PBmH1QiVOFYv/YDR4a5NVHrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923880;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TcGd7tf4eoytUM8M7m9rkAEhesbxMEMAATmBpAenc4I=;
	b=yrO6Nv2UeuR436eX5273uZwgPewWZ4BNZu/K28uM1kZGA5Brz04EDMaWSAwTce71Und9
	 rfodhKASGn6ktC2QQvBm2T+Sqo6fzpX5cdvKM9mo+1OoPqge3X8gbrW387Pb5pwHYSL25
	 /beuLx87bkS0rz5bj8dMwZDZ6WywbHU2E/Bs4reSw0hK38K3fmKsl36MEYfXVfI8mxFRP
	 AnZ9e56bCrv82GZggWV03NoD6h+hR9YKt9E0KAZ2xCbvSor6on1QW5Gd1VUooYr1tWyCw
	 c8Fm73fZq+ssIyVmtY2CGSUH9k9LnqXA1dyuJQRHR8tUuUP3uMhcR0cfEusafs27bCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hU9PLsC/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C035606A333;
	Tue, 22 Dec 2026 07:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hU9PLsC/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA2801F000D9;
	Tue, 22 Dec 2026 07:17:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797923879;
	bh=TcGd7tf4eoytUM8M7m9rkAEhesbxMEMAATmBpAenc4I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hU9PLsC/KqzKjup2FabOnrFJuTK8KC18lGSSl2kJ0enJlm0rtuW5+m5lkQU7FbbSJ
	 NQ28xR0fW5Cups3HyVqmmAUTrlg9rojUt9FDMW3l9sAF4/p5mZFuynY4/tM8TUJyL2
	 UnFbHRC+17Yb/pYvFFnsTlctpAfIdpTvw8lxeEk93wt4UIZsrdCn3ZzOVFMgjGaWTF
	 DFty47PAcPwA+6LQVVzWeZChltC8Aa4BNnX2yeeznTNXWElw+BEiN+BgHbYgN4Tylp
	 3Jd6Wi1SCdKv1T6JVO3o7AZTukEAKC4KtAtqAIJ70bI28ULDq1HpDO1YNw5lbyXSr+
	 dG6uxapZnv5Og==
Message-ID: <sashiko-outbox-283920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] scsi: target: core: Reject malformed ISIDs in iSCSI
 TransportIDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ciro Iriarte" <ciro.iriarte+software@gmail.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <709c8c0b-cb8e-4a42-8246-2d1f8a9681a1@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
 <709c8c0b-cb8e-4a42-8246-2d1f8a9681a1@gmail.com>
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
Date: Tue, 22 Dec 2026 07:17:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] scsi: target: TOCTOU strlen() OOB read in
  iscsi_parse_pr_out_transport_id()
--

commit 81863a69d28a2deea4fe6cf47fcc2c10202998ad
Author: Ciro Iriarte <ciro.iriarte+software@gmail.com>

scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs

This commit tightens ISID validation in iscsi_parse_pr_out_transport_id()
so that format 01b iSCSI TransportIDs must carry exactly twelve
hexadecimal digits after the ",i,0x" separator.

> diff --git a/drivers/target/target_core_fabric_lib.c b/drivers/target/tar=
get_core_fabric_lib.c
> index ccfeba64518c2..150832cb7a147 100644
> --- a/drivers/target/target_core_fabric_lib.c
> +++ b/drivers/target/target_core_fabric_lib.c
> @@ -299,6 +299,7 @@ static bool iscsi_parse_pr_out_transport_id(
>  	u32 tid_len;
>  	int i;
>  	u8 format_code;
> +	u8 isid[6];
> =20
>  	/*
>  	 * The 4-byte iSCSI TransportID header (FORMAT CODE + 2-byte ADDITIONAL
> @@ -373,13 +374,17 @@ static bool iscsi_parse_pr_out_transport_id(
>  		}
>  		/*
>  		 * The registration code reads the ISID as a C string, so
> -		 * require a NUL inside the rest of the descriptor.  Keep the
> -		 * existing minimum of 8 bytes after the separator: a valid
> -		 * ISID is twelve hex digits, and target_isid_to_bin() falls
> -		 * back to the first eight characters of anything else.
> +		 * require a NUL inside the rest of the descriptor.  The ISID
> +		 * is six bytes (RFC 7143) carried as the twelve hex digits of
> +		 * its value.  Reject anything else, an empty ISID included:
> +		 * it would be registered with isid_present_at_reg set and a
> +		 * binary ISID that target_isid_to_bin() makes up from the
> +		 * text (zero for an empty one).
>  		 */
> -		if (buf + tid_len - p < 8 || !memchr(p, '\0', buf + tid_len - p)) {
> -			pr_err("Incomplete or unterminated ISID in iSCSI Initiator port Trans=
portID\n");
> +		if (!memchr(p, '\0', buf + tid_len - p) ||
> +		    strlen(p) !=3D 2 * sizeof(isid) ||
> +		    hex2bin(isid, p, sizeof(isid))) {
> +			pr_err("Malformed ISID in iSCSI Initiator port TransportID\n");
>  			return false;
>  		}
>  		*port_nexus_ptr =3D p;

[Severity: Critical]
Can the unbounded strlen(p) read past the mapped buffer if a guest
modifies the TransportID between memchr() and strlen()?

When a LUN is exported to both vhost-scsi and an iSCSI TPG,
vhost_scsi_map_to_sgl() pins live guest RAM directly into the scatterlist
and transport_kmap_data_sg() maps multi-page buffers with vmap(), which
places an unmapped guard page at the end of the mapping.

CPU0 (host)                       CPU1 (guest)
core_scsi3_decode_spec_i_port()
  spin_lock(&dev->se_port_lock)
  ...
  iscsi_parse_pr_out_transport_id()
    memchr(p, '\0', ...)
                                  overwrites trailing NUL in guest RAM
    strlen(p)  <-- faults on vmap() guard page

Because core_scsi3_decode_spec_i_port() calls
target_parse_pr_out_transport_id() while holding dev->se_port_lock, a
guard-page fault inside strlen(p) crashes the host in atomic context or
leaves dev->se_port_lock wedged.

In addition, hex2bin(isid, p, sizeof(isid)) validates into a discarded
stack array while *port_nexus_ptr =3D p still hands back a pointer into
guest-writable memory, so a concurrent guest write can bypass the ISID
check after validation.

Computing the length directly from the pointer returned by memchr() avoids
the second unbounded scan, and copying or formatting from the validated
isid bytes avoids re-reading guest memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/3b6ef252-c1c7-4f71-=
8c40-0acdf84a8c7b@gmail.com?part=3D2

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486786;
	b=tvM7bwd5Jm44AT3hOhy5L/QG8z6h18ZAAbQplEekz+iMkZxS4FgDjajcd75iS2gKBKNk
	 lfP8c+jrlZYKztQeP+aR8fisW6gX/B2DXeJ0M7l6xx+lGULvdtYu2QfKwqdZXRVHciPIv
	 0YE+zLbBkNVHAd0aqFa2PuGmGSfXHY8PSaCT2xISOdmn4k9ur7eisRA40XpLH8YbS+6Eg
	 unes5I/rPSD9s/SpUzWgPNJgZE1zjeoSytMEp06sDOkfbUNhJ8J6Jv6BrvrBANiD+2DkL
	 80P8MMgfU1xCpHBSLdimH5nzDusH7lgP+xHc77Xnrg5cPs/DSkLoxcwd2DdSBHWHsIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486786;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nK9N9aaff6XA5fkdgn+OKsKh+234I0hg2939SLO7izU=;
	b=JIeC1IhiHaTJUBKuBNlpUw0LWttNZGCsVr3iBz+SZmXIfCuiCYph2/dQS7A65N3B6Isq
	 7b8XUkvDRr8UBAfCbJh6L34Zeko1UlFWpMYBPHPKQQy/zmZ7Z9+Y5qqAUBcT6vlk68eKF
	 gSWBgfQjAVPczk6KFJ2jNaBOGA4077eGvqWyTBPQ5z9cEavE+rkSAKKkmr/jv0ZAl9nQg
	 BUaJeKHrQWGBCZ0FF3VXfZSbCm1tu+hdPJOiRftl4fJ4nAkjMSztO+O9M5jom7+adCEIl
	 QfTBudnV9AE5nK16qf9h6AHkZgFRKw0VqX+MZ1hL3+Pc2Pf4nPXwJ0ca9L00s6h5PFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfVA2iRU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E711606A326;
	Thu, 17 Dec 2026 05:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfVA2iRU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC43D1F01571;
	Thu, 17 Dec 2026 05:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486786;
	bh=nK9N9aaff6XA5fkdgn+OKsKh+234I0hg2939SLO7izU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UfVA2iRUVmRlb25HEmqWe7LxVoII8fW1dC5cjlcqxAjDg4Cw6W+5yTpjbPJ2UH/Qv
	 /5ocggdWRLxgz4CQJcNQIk1BCmhZHVGJCg84oCihwj9nOMMJKhhV3NCN5eG6+f3DVt
	 0RwUc0Gg5rTSPtO2UouxGvKV06++Q9K+SGEXkM8xUIz+kkzdt/lKS699iMleJaNOoU
	 HQXchgBy+xjUxhygWw0szN/O3jVBq+qAFLdIEzGUDaf/vc8AoVgDFd60qg6tfb5HI0
	 o2blUIAz8W1XhTiRArHbqL8nuD7tQGVn8lmnt/7SGpv0+c8TFoOGIr/sXnTUaDZmsQ
	 EIA6VeZocSnaA==
Message-ID: <sashiko-outbox-274565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] scsi: target: core: Check the I_T nexus
 registration for non-holders
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ciro Iriarte" <ciro.iriarte+software@gmail.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <f3fbb96c-199b-4a99-b57e-200455fb0078@gmail.com>
References: <2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com>
 <362d9b46-7a57-41e6-baf8-d281479beced@gmail.com>
 <f3fbb96c-199b-4a99-b57e-200455fb0078@gmail.com>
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
Date: Thu, 17 Dec 2026 05:53:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: target: hot-path lock and O(N) scan in
  core_scsi3_nexus_registered()
- [Low] scsi: target: binary ISID collision in
  core_scsi3_nexus_registered()
--

commit 0a20b21e7036b8fcc598792e1a9fa30525f36595
Author: Ciro Iriarte <ciro.iriarte+software@gmail.com>

scsi: target: core: Check the I_T nexus registration for non-holders

This commit replaces the per-ACL DEF_PR_REG_ACTIVE check in
core_scsi3_pr_seq_non_holder() with core_scsi3_nexus_registered(), which
walks the device registration list under registration_lock and matches by
NodeACL and binary ISID.  It also defers the lookup to the CDB branches that
depend on registration status and drops the isid_mismatch parameter.

> diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core=
_pr.c
> index 7b0a328766109..b8f8f41aefd42 100644
> --- a/drivers/target/target_core_pr.c
> +++ b/drivers/target/target_core_pr.c
> @@ -330,49 +330,67 @@ target_scsi2_reservation_reserve(struct se_cmd *cmd)

[ ... ]

> +static bool core_scsi3_nexus_registered(struct se_cmd *cmd)
> +{
> +	struct t10_reservation *pr_tmpl =3D &cmd->se_dev->t10_pr;
> +	struct se_session *sess =3D cmd->se_sess;
> +	struct se_node_acl *nacl =3D sess->se_node_acl;
> +	bool has_isid =3D !!nacl->se_tpg->se_tpg_tfo->sess_get_initiator_sid;
> +	struct t10_pr_registration *pr_reg;
> +	bool registered =3D false;
> +
> +	spin_lock(&pr_tmpl->registration_lock);
> +	list_for_each_entry(pr_reg, &pr_tmpl->registration_list, pr_reg_list) {
> +		if (pr_reg->pr_reg_nacl !=3D nacl)
> +			continue;
> +		if (!pr_reg->isid_present_at_reg ||
> +		    (has_isid &&
> +		     pr_reg->pr_reg_bin_isid =3D=3D sess->sess_bin_isid)) {
> +			registered =3D true;
> +			break;
> +		}
> +	}
> +	spin_unlock(&pr_tmpl->registration_lock);
> +
> +	return registered;
> +}

[Severity: Low]
Can comparing pr_reg_bin_isid against sess->sess_bin_isid misidentify an
unregistered session with ISID 000000000000 as registered?

target_isid_to_bin() returns 0 for both 000000000000 and an empty string.
iscsi_parse_pr_out_transport_id() accepts a Format Code 01b TransportID with
a leading NUL after ",i,0x" when at least 8 bytes remain, storing
isid_present_at_reg =3D 1 and pr_reg_bin_isid =3D 0.

An unregistered session with ISID 000000000000 on the same NodeACL then
matches here and is allowed I/O under Registrants Only or All Registrants
reservations, while __core_scsi3_locate_pr_reg() rejects it via strcmp().

Uppercase 12-hex-digit initiator_sid values loaded from APTPL metadata also
diverge, since hex2bin() in target_isid_to_bin() matches them here while
__core_scsi3_locate_pr_reg() compares them with case-sensitive strcmp().

[ ... ]

> @@ -530,6 +554,8 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd=
 *cmd, u32 pr_reg_type,
> =20
>  		return ret;
>  	}
> +	if (registered_nexus < 0)
> +		registered_nexus =3D core_scsi3_nexus_registered(cmd);

[Severity: Medium]
Does calling core_scsi3_nexus_registered() here introduce lock contention a=
nd
an O(N) list scan on every non-holder I/O command?

Previously, non-holder I/O from other initiators checked DEF_PR_REG_ACTIVE
under RCU.  Now __target_execute_cmd() -> target_check_reservation() ->
core_scsi3_pr_seq_non_holder() takes pr_tmpl->registration_lock inside
dev->dev_reservation_lock and walks registration_list on every read or writ=
e.

Holding dev->dev_reservation_lock across the scan serializes all LUN I/O
including the reservation holder.  Acquiring registration_lock on the data
path can also stall LUN I/O behind configfs readers such as
target_pr_res_pr_registered_i_pts_show() that hold it while formatting outp=
ut.

This lookup also runs for other_cdb commands under PR_TYPE_EXCLUSIVE_ACCESS
and for reads and writes under PR_TYPE_WRITE_EXCLUSIVE, even though those
outcomes do not depend on whether the nexus is registered.

Protecting registration_list with RCU (or tracking registration state per
session) and skipping the lookup for PR types that do not need it would avo=
id
the hot-path lock and scan.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/362d9b46-7a57-41e6-=
baf8-d281479beced@gmail.com?part=3D1

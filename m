Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364467;
	b=AMP1A1R1QSw4gdM2XFP3qIVLqz6dYS5whBybE/zkMy9Qo+kx51RMl5mSXSYnwlz5qDe3
	 8qt94kxrm6Zz3HNj0IFsrtWDgkhneFQxsw8er9Yf+Ta/SzwR73Dm/zDKx10EusokL+UFK
	 Lt0gtsGhl24S9m5r4TscKqSOZnj3EaYEdoi7/wguNTRWSvFWvu9o8he86UyVGNLBNZVu/
	 IPi0a+/CIrNEyR2CdFnETg0RiXqQpVxeCZVG6S4JJqtNGD41ykoIR9ghDGl0JwkHSjGno
	 CNdDWpWfwEdz+DdKJz8H97RY9DuHGqQuMzS8ymgwnlv5FQXhiX74u18CTrPGULfSlxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364467;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uECx6AqESYObZ8Dx810CCXKX6Dy4xPo589Zi/vPCaNI=;
	b=P0O7s1AHbAN8hjFnspcJ32Fpss6k7T7HTxg1zJFrsGobRotz72/7ScGtrh+tvjG05xY2
	 Kaf207ajnitUJwfM2gC98p0u5KtZ/Ka+YM6kHWhR13qx200pRpeTdbp/VlUrfg46EHRvY
	 mOkp5z7UAmMkmUXosOjpGZVwBnM6/JPmr5kTs+kqNKs2VdiO5iuncfH45+P08X497N2XU
	 VB38jU35JjtTrkYqaiBEpIX3ux/rTgr2QQRRQ+ixjDE3SI+c3i//+h00oCrcSHH84gtNy
	 EHKYQDlBFW84srrVR3oilfSrCliQo5L3lQ6jDxRkniK80DihYhbQmCbtGcgQalxP9GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vb4Szz7i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89F8606A32C;
	Fri,  4 Dec 2026 06:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vb4Szz7i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4130F1F000C2;
	Fri,  4 Dec 2026 06:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364467;
	bh=uECx6AqESYObZ8Dx810CCXKX6Dy4xPo589Zi/vPCaNI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vb4Szz7iEJuAnjb0ZzOg0h/GLOci+jndJooFpcItHmfwV63YUpfGRiAhtAa1BEOcC
	 ZdqDnP1g/Z4S4/qxGeMVTRfR7sP9tuiMgdAS/3e/V81txc6dTyEhNDV9nw6+eL7Xig
	 mK05cAaTGD2ZRd0wbp68Wy6koSnY6Cj2xbAo/PgsvWlVbSDVD32jkpflZPiO6EcUim
	 1zBxwV0hvdzuDmcT4eYH1oMjB+qR2v93bldIcQ0zZimH1EmJxThlJtmmkYcAWurkh7
	 3+cYqBr41i+5+uMr310rktTxuws2p0HQXOGh7FE4qmoZksbKIW+6vTTvkmOaAjG+CV
	 Wwt+Qktfhdueg==
Message-ID: <sashiko-outbox-249185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] scsi: target: iscsi: Reject SendTargets=All on
 Normal sessions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261204054735.45435-3-bugs@stellman-greene.com>
References: <20261204054735.45435-1-bugs@stellman-greene.com>
 <20261204054735.45435-3-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:07:46 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: target: iscsi: empty Text PDU bypasses Normal-session
  SendTargets check
--

commit 716dd73bbcd2e3457f8206ab625d6269131c3acb
Author: Andrew Stellman <astellman@stellman-greene.com>

scsi: target: iscsi: Reject SendTargets=3DAll on Normal sessions

This commit rejects SendTargets=3DAll text requests in
iscsit_process_text_cmd() when the session is a Normal session
(SessionType =3D=3D 0), rather than returning visible target names.

> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index 7bf4a3b0998fb..eaaf0a4177b04 100644
> --- a/drivers/target/iscsi/iscsi_target.c
> +++ b/drivers/target/iscsi/iscsi_target.c
> @@ -2197,6 +2197,8 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, s=
truct iscsit_cmd *cmd,
>  	text_ptr =3D strchr(text_in, '=3D');
>  	BUG_ON(!text_ptr);
>  	if (!strncmp("=3DAll", text_ptr, 5)) {
> +		if (!conn->sess->sess_ops->SessionType)
> +			goto reject;
>  		cmd->cmd_flags |=3D ICF_SENDTARGETS_ALL;
>  	} else if (!strncmp("=3Diqn.", text_ptr, 5) ||
>  		   !strncmp("=3Deui.", text_ptr, 5)) {

[Severity: Medium]
Can an empty Text PDU on a Normal session bypass this SessionType check and
still enumerate all visible targets?

On a Normal session, an initiator can send an immediate ISCSI_OP_NOOP_OUT
with ITT=3DX and TTT=3D0xffffffff (which stays on conn->conn_cmd_list with
cmd_flags =3D=3D 0), followed by an empty ISCSI_OP_TEXT PDU (dlength=3D0,
ISCSI_FLAG_CMD_FINAL set) using the same ITT=3DX and any TTT !=3D 0xfffffff=
f.

iscsi_target_rx_opcode() looks up that command solely by ITT via
iscsit_find_cmd_from_itt() without checking that it is a Text command.
iscsit_setup_text_cmd() then sets cmd->text_in_ptr to NULL, so
iscsit_process_text_cmd() jumps to empty_sendtargets and skips this check.

Because iscsit_build_sendtargets_response() only filters g_tiqn_list when
ICF_SENDTARGETS_SINGLE is set and never checks ICF_SENDTARGETS_ALL or
SessionType, it returns every target visible to the Normal session's ACL.

Guarding the !text_in path on Normal sessions when ICF_SENDTARGETS_SINGLE
is not set would close this bypass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204054735.4543=
5-1-bugs@stellman-greene.com?part=3D2

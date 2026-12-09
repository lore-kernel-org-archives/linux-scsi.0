Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786391;
	b=IIhF6jt+R32e5J4kFfzAwZ6qcdqvknde8bJUKB6a0wiRji0N+zJ4RdIEvqEtfoQZtzei
	 rN1LgpA1LcYyB7NE+9l8+PWQO3HMbvMam/bY+pD+JchUXq/S6Gwc8EQLiIeLLQ+IdF94e
	 N2D02LaWNaGeyUGecGPwJSgRM5CxY7AxprYTHjodlwOtRDjrLDI4GWBcbfWja0Dc4VXKY
	 eMcfTiny4Lq+yKEzQTAKWZ+uO7TuRoNjbqXCdi4CWR+2aLxochrn5KCfMsyWjfbDqychf
	 f0R+vogmhP8pw6zLGM+Sk/9zXlwsqtTE/efp+xyxYgO9uXhTTYPASOfOb2u3grnrwWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786391;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=breOVEy5RQzullkFrar3rmh5kKdjlPtTjQDQEH6EFqo=;
	b=OTGbRgq23vbGBFNWTA1pfmDlj2oRdYCHfkjRflKVbylnnKIuVNViQQDwfPDtSzgStC01
	 bpTW6R8tYr1eEm29CyNRC6/vMEvlhgdXfTED4HQh9CRHSUsTWRyjcwYkqXoHGBhEMHQ/k
	 AorG5q8asot6wnik5gYPw9v+avCYVwh97/bB4tm1/131Xg1QnihJZygYpikwGr0KWYYiI
	 9DD5/UnVGnmoUUJauSHSQdRmUShW2s5IyjP9tdu42BfOShOs1RGygrDGNDzJ0qIZB4JhO
	 f0mT7+ilztwILkcAiRJj/T0ycl7fgoq2yhpj+dnA63i2xpR73jfsnTFJXEKdf0NMuag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TibXJ9/c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9308B606A31D;
	Wed,  9 Dec 2026 03:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TibXJ9/c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE21D1F0092B;
	Wed,  9 Dec 2026 03:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796786391;
	bh=breOVEy5RQzullkFrar3rmh5kKdjlPtTjQDQEH6EFqo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TibXJ9/co/Xk7/Kd/gQS9P/6s4BF2NLs/GskKE7PgSxXTu2EGHnN8RPaahKiru4nx
	 doPzOUEz8qz1h+jSr+YiGPXiDtseyYvSaRDJC5b6rEFZgk/WRiq19h6JLl14lHcttC
	 r2hh4662n37BQM+6vJ2BfIpoRQ5QqM8SP/xgeOE1sSgVe4umoRaWzJFDQpCxvabG68
	 H3wRzooarwk7Z2gP04sZPWfNKyV1yx51E/h+VJ3NE1p8g0hXG9tsWfF4kiBAf/1z4B
	 CachRy6BZ8gV2VJBiyJGSo7Q2yczfvHCMyqiO5wmHAnry1Xr96WSH0J8uxyK0MKXae
	 l36KWnLZg77tw==
Message-ID: <sashiko-outbox-257967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] scsi: target: iscsi: keep the SendTargets key
 across Text continuations
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tw6FzIFBlcmVzdHJlbG8=?= <tomas@solveintelligence.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, linux-rdma@vger.kernel.org
In-Reply-To: <20261209025542.89773-3-tomas@solveintelligence.com>
References: <20261209025542.89773-1-tomas@solveintelligence.com>
 <20261209025542.89773-3-tomas@solveintelligence.com>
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
Date: Wed, 09 Dec 2026 03:19:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: target: iscsi: early ICF_TEXT_CONT_READY in
  iscsit_build_text_rsp()
--

commit a7bf50ba3e9df3a7af87256e24a1bdfb5c5730d8
Author: Tom=C3=A1s Perestrelo <tomas@solveintelligence.com>

scsi: target: iscsi: keep the SendTargets key across Text continuations

This commit keeps cmd->text_in_ptr across multi-part SendTargets Text
exchanges and identifies continuation requests by their Target Transfer Tag
instead of a NULL text_in_ptr.  It also avoids overwriting cmd->text_in_ptr
with NULL for empty Text requests in isert_handle_text_cmd().

> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index f03eb46f3f171..c43bb44973337 100644
> --- a/drivers/target/iscsi/iscsi_target.c
> +++ b/drivers/target/iscsi/iscsi_target.c

[ ... ]

> @@ -2198,15 +2196,19 @@ iscsit_process_text_cmd(struct iscsit_conn *conn,=
 struct iscsit_cmd *cmd,
>  	unsigned char *text_in =3D cmd->text_in_ptr, *text_ptr;
>  	int cmdsn_ret;
> =20
> -	if (!text_in) {
> +	/*
> +	 * An empty request with a valid Target Transfer Tag asks for the next
> +	 * part of the response.  The command keeps its text_in_ptr, which
> +	 * names the target a SendTargets=3D<name> request asked for.
> +	 */
> +	if (hdr->ttt !=3D cpu_to_be32(0xFFFFFFFF)) {
>  		cmd->targ_xfer_tag =3D be32_to_cpu(hdr->ttt);
> -		if (cmd->targ_xfer_tag =3D=3D 0xFFFFFFFF) {
> -			pr_err("Unable to locate text_in buffer for sendtargets"
> -			       " discovery\n");
> -			goto reject;
> -		}
>  		goto empty_sendtargets;
>  	}

[Severity: Medium]
Can publishing ICF_TEXT_CONT_READY early in iscsit_build_text_rsp() race
with a pipelined continuation request in iscsit_setup_text_cmd()?

Commit "scsi: target: iscsi: only continue a Text command that is waiting
for it" sets ICF_TEXT_CONT_READY under cmd->istate_lock before
iscsit_build_text_rsp() reads cmd->targ_xfer_tag into the response header
and updates MaxCmdSN.

TX thread                            RX thread
iscsit_build_text_rsp()
  spin_lock_bh(&cmd->istate_lock)
  cmd->cmd_flags |=3D ICF_TEXT_CONT_READY
  spin_unlock_bh(&cmd->istate_lock)
                                     iscsit_find_text_cmd_from_itt()
                                       /* claims ICF_TEXT_CONT_READY */
                                     iscsit_setup_text_cmd()
                                       cmd->immediate_cmd =3D ...
                                       cmd->targ_xfer_tag =3D 0xFFFFFFFF
  hdr->ttt =3D cpu_to_be32(
      cmd->targ_xfer_tag)            <-- emits 0xFFFFFFFF with C=3D1
  iscsit_increment_maxcmdsn(...)     <-- reads clobbered immediate_cmd
  cmd->maxcmdsn_inc =3D 0
                                     iscsit_process_text_cmd()
                                       cmd->targ_xfer_tag =3D
                                           be32_to_cpu(hdr->ttt)

An unauthenticated discovery peer sending a pipelined continuation with the
matching ITT and TTT (known from part 1 on a 3+ part exchange) can win this
window, causing the TX thread to emit a Text Response with C=3D1 and
TTT=3D0xFFFFFFFF and corrupt session MaxCmdSN accounting.

If that pipelined continuation also carries a future CmdSN,
iscsit_handle_ooo_cmdsn() sets ICF_OOO_CMDSN in cmd->cmd_flags without
cmd->istate_lock, racing with cmd->cmd_flags updates in
iscsit_response_queue().

Moving the ICF_TEXT_CONT_READY publication in iscsit_build_text_rsp() after
header construction and resetting cmd->maxcmdsn_inc would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209025542.8977=
3-1-tomas@solveintelligence.com?part=3D2

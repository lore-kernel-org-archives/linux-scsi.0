Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021340;
	b=jrJT6WW/sahFZd48cZXQPds9/p9BJoKPyih0kRSAiVaqHlB4yJ1izTy5WjPtkV8OAg73
	 k08EItz8CFYEKcGUDXoOdPNunUFjgFO8SKFiUBhZRrjuwuYTzvdArc8/RSUycs2EAGaJW
	 fGKBnlzhH9D02ILcgR+8omRtfEcyRewouwYUm/eklJOrea1GbcICcjnu+MKenvcLOAW/F
	 SART3FADnUkctW0ZoLhwkeeM+XEsKE0ObnBXtvtVo9ytnB6gqwGKBV4fBWY2s7TERLW75
	 kMXs+lbN8Y5gj6Ij6L31kBaSgoQrHwk1m/yU4SQ6WJZOET22g/Fw0GndAxVyGWKGKMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021340;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EgrtwTd+elW+Z9+AAIwvvvM43cwSm2n0rWW/jo/wDqw=;
	b=R2vNOfxUdEV6HNZ4XppwTpvW0auKCd0F0pamE7FLkfjE1vc/xmDMZBuOAw3RwbIYf8lx
	 QcoebUZcgt9ssAoLKlgMHPQWnf1lbYQMXp+5N9y8LO2owSuZEiZlGKlv3tBmRFM2XpFq6
	 YFVN4njfaawk4HahK8TKpgqM7YwtwplG3CrjVGw+fQfdYhKnu0LHeW7rUrfJAPM3JZdVz
	 GMyg9Aqku76AYZXSWfujobyW39RFnwGgx6+6IOHGGz8Uck+73PZ//11QvArsSlF3dTTAH
	 ujysHQe0X+MZA3v1Lnij6p60GKmBMZ1TMfT2WbCddzHJaMV+PuYNzi8qcz5T+oWsvNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUjTFlaO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE59606A325;
	Mon, 30 Nov 2026 06:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUjTFlaO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7054B1F00896;
	Mon, 30 Nov 2026 06:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796021339;
	bh=EgrtwTd+elW+Z9+AAIwvvvM43cwSm2n0rWW/jo/wDqw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oUjTFlaOUX0TghMH9tKoTbAVv6IkoCEBqzRUMNTmaAbQM0rEYP6nrmLsHcokydoIW
	 /nT3zHXJBqh6T4w1gaThtU72nHnDlCQHfNbrse+rB5NHBmtCifnbuX4SZRurwt2co4
	 NG/oV4tSr8qXUHlJ6NKXsEYNuJFGnm3aE8c/y2u5ukH4q1UHJFcUVFB6RFFln06XEg
	 n+KrHt+I3B1b/vmbeu1R+CG4L08cPvJTXpDs4KPnPsopi8w6N7nJoTqrCRKFVI/zhm
	 1pzBeBFxoxRqP8Rj+8bnHE2gmJNmCuX9iOzCiLUzF9M42SU0ZdVb2Um+vKfrrSuKwU
	 tBFiE5IefbIbQ==
Message-ID: <sashiko-outbox-240527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: target: iscsi: Reject SendTargets=All on Normal
 sessions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261130063456.58615-1-bugs@stellman-greene.com>
References: <20261130063456.58615-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 06:48:59 +0000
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
- [High] scsi: target: iscsi: memory and tag leak in
  iscsit_process_text_cmd()
--

commit a6aa92f926647a8f3a5142bf12aecdd7f9d82ae7
Author: Andrew Stellman <astellman@stellman-greene.com>

scsi: target: iscsi: Reject SendTargets=3DAll on Normal sessions

This commit rejects SendTargets=3DAll text requests received on Normal
(operational) iSCSI sessions with a Protocol Error Reject.

> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index 2b4956f46c132..c177ccfe53c64 100644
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

[Severity: High]
Does jumping to reject here leak cmd, cmd->text_in_ptr, cmd->buf_ptr, and
the session command tag?

In iscsit_process_text_cmd(), cmd is only linked onto conn->conn_cmd_list
after the SendTargets checks succeed, and the reject label calls
iscsit_reject_cmd(), which passes add_to_conn =3D false to
iscsit_add_reject_from_cmd():

drivers/target/iscsi/iscsi_target.c:iscsit_process_text_cmd() {
    ...
	spin_lock_bh(&conn->cmd_lock);
	list_add_tail(&cmd->i_conn_node, &conn->conn_cmd_list);
	spin_unlock_bh(&conn->cmd_lock);
    ...
reject:
	return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR,
				 (unsigned char *)hdr);
}

Because cmd is never added to conn->conn_cmd_list, neither
iscsit_ack_from_expstatsn() nor iscsit_release_commands_from_conn() will
free it on iSCSI/TCP or cxgbit connections.  Each rejected SendTargets=3DAll
request on a Normal session leaks cmd->text_in_ptr, the cmd->buf_ptr
allocated in iscsit_add_reject_from_cmd(), and a tag from
sess->se_sess->sess_tag_pool until the session runs out of tags.

Calling iscsit_add_reject_cmd() (which passes add_to_conn =3D true) instead
of iscsit_reject_cmd() at the reject label would ensure cmd is tracked on
conn->conn_cmd_list and released during command acknowledgement or
connection teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130063456.5861=
5-1-bugs@stellman-greene.com?part=3D1

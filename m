Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300591;
	b=zTSNy4xP1DlxIA49/RzL7bE5NZKxsz47R+RBcE/igR3I0szpmtECE2db6L2Aq8/nIgKE
	 kOmzJYpiIIi7tgmYkci720UdLX1rSJLMtKWR3w9tv3IgfxyKaiOc1Jh17ghLX2xgzJ8sj
	 oXY/ml8lwQNwVE3EhnN7NxNtZLygGnuZqLIXhDtl49nzEmNbCx22C28vg4sRjOIZGqQOA
	 9EqpxDg5ea+KyBlaxuLLmHdUZD03ieiyJlhI9bARiEQ4kxljdA83GTSK2dd0ZsFxFUOjz
	 V3CuBB8n6G4IRXAPs1o1vjx4FFUUJj3LZ54sNm3+UqBCxl2F8+KF8oVxJsnAvsCp+ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300591;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KaIiN8XdXcYFokE66l98oiZ8KO5OIB1ejJekZau1YwM=;
	b=Japyg5euzXuIzBQEqr2y18ASU1YG4hrWjAPrE/j9lEP0ePoVaDIauRRsWNoeFaas61B5
	 zLe9RngtYPIlK5GrIM7e75R+6OjD5tJCGZHTqoXcnJzvji/VvDPmrox85ezMb8gKblR4f
	 t+2tXnPwyrgGORiedrERtCrP9rsBMgNtlffEKG9kbyvxuofKJmhsEQepHdN3rHlK+Qicx
	 mUh2uOl6DaoSTsPjc5dYWNYa8E8orjfntcaoUR6Wh1guLW4KI4YFaFBdzaHiaHouXe20z
	 XGksmh38EKKkKEtSYlUAuAHPNxPUdhPz4kFA49aYtdivK+in2R5zM6P9W+DiriIwVNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqVYSDZg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F6D606A33E;
	Thu,  3 Dec 2026 12:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqVYSDZg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87F901F008A0;
	Thu,  3 Dec 2026 12:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300591;
	bh=KaIiN8XdXcYFokE66l98oiZ8KO5OIB1ejJekZau1YwM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mqVYSDZgARDyAG/+/kSiAeP9Rwwy40FcGR+sJxPYbAdNP7eNibL3F3rTxXqWiiDKs
	 5ubf6nzRsDuZNQnEQYGvjsBShdV79hLRT/489V8cHPJItKCo7UxnSA43AlXmZnAaBg
	 Z7cGxLIrDo+vv9egNxEjgWbsGwxHJsPHOW+1fJ462iKbzmbizVMqsoaPqoH4MjOeUf
	 lG9XP1oxVpqNTzbNvq9BOpABYz5EGt8kqrpFNYJVehC8cNQeUfsV06EPkMHwbi+3Sz
	 c+Cuvr6shzX+2cCGnQ7NEg6YC8V7QJwbJrkeNIh1xhRCCXaHUbBP0F1eIrtISJZbSz
	 YgTjEE/mOzNGQ==
Message-ID: <sashiko-outbox-247713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: target: iscsi: do not re-add a listed command on
 Text continuation
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261203-iscsi-text-double-listadd-v1-1-dff966a10cf0@jamessawyer.co.uk>
References: <20261203-iscsi-text-double-listadd-v1-1-dff966a10cf0@jamessawyer.co.uk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:23:11 +0000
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
- [Medium] scsi: target: iscsi: silent acceptance of non-empty Text
  continuations
--

commit fbebc5c9e35a6a434da55856a409f70ce970dbfd
Author: James Sawyer <james@jamessawyer.co.uk>

scsi: target: iscsi: do not re-add a listed command on Text continuation

This commit guards list_add_tail() in iscsit_process_text_cmd() with
list_empty(&cmd->i_conn_node) so a reused Text command on a continuation
request is not linked onto conn->conn_cmd_list a second time.

> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index 124ff269b8e75..1cbec5f1447fa 100644
> --- a/drivers/target/iscsi/iscsi_target.c
> +++ b/drivers/target/iscsi/iscsi_target.c
> @@ -2226,8 +2226,13 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, =
struct iscsit_cmd *cmd,
>  		goto reject;
>  	}
> =20
> +	/*
> +	 * A Text Request with TTT !=3D 0xFFFFFFFF reuses the command found by
> +	 * ITT, which is already on conn_cmd_list. Only link new commands.
> +	 */
>  	spin_lock_bh(&conn->cmd_lock);
> -	list_add_tail(&cmd->i_conn_node, &conn->conn_cmd_list);
> +	if (list_empty(&cmd->i_conn_node))
> +		list_add_tail(&cmd->i_conn_node, &conn->conn_cmd_list);
>  	spin_unlock_bh(&conn->cmd_lock);
> =20
>  empty_sendtargets:

[Severity: Medium]
Should iscsit_process_text_cmd() reject a non-empty Text continuation
instead of silently skipping list_add_tail() and proceeding on the reused
cmd?

Multi-sequence SendTargets continuations (hdr->ttt !=3D 0xFFFFFFFF) are only
valid as empty requests taking the empty_sendtargets path.  Letting a
continuation with a SendTargets=3D payload run leaves the reused cmd in an
inconsistent state.

iscsit_setup_text_cmd() resets cmd->targ_xfer_tag to 0xFFFFFFFF, and the
non-empty path never restores hdr->ttt.  cmd->read_data_done also retains
the prior offset and skips bytes of the new SendTargets response.

iscsit_process_text_cmd() ORs ICF_SENDTARGETS_ALL or ICF_SENDTARGETS_SINGLE
into cmd->cmd_flags without clearing prior flags.  Switching from
SendTargets=3Diqn.x to SendTargets=3DAll leaves ICF_SENDTARGETS_SINGLE set,
causing iscsit_build_sendtargets_response() to filter targets against "All".

Rejecting non-empty Text continuations before mutating cmd, using
iscsit_add_reject(), would prevent both the list corruption and the
corrupted SendTargets state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-iscsi-text=
-double-listadd-v1-1-dff966a10cf0@jamessawyer.co.uk?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778533;
	b=pLZIvpmPzgQaF5p46uF74Ksrg+VWibbPOvxOMwcw7DPs/uDnjX2t66yBD9yPMYSlFpCr
	 Js2/ctbQX0uIlTnM+smHenpATCkQhjNrll12/Rxysrk+8kQnXAB6lV185ZP6d4bY1jHpJ
	 Y+Zsmn+3zvl9h21QW79vr9GaIKe7V9/ACtjCuvN80xzyV3Z7bK9qBuOwqzHhvs/8eryrC
	 /PmuyLjMfc0JFN4gk2DcS79O47MIz0abtS/meRapPSCOBFyRWhAPof+JT12gQj6Qdv+sZ
	 AGQ8HB/MjMx7SBF2jSoGO78hGi3tKiE2oWKGy33lreFtKB58/OP5jssqqxSajQGGV5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WCxVVWMyKSctaoc/fHzh7NmuD2f+Pz/NT46EOpHYOIc=;
	b=b2wwH6WBoCBBMwlAq3vtUYBYPYVgA9irNxOsjBGRt4RV6yCaQcCcvASSVAT6888ekcK3
	 hXuTBJOmrPh6P7H+rR5+ecRin+nScZRYDDBK34lKnkER9vIR9HDuH6KY9/T9Ekt1n2DUl
	 ojmGqif8EX0DaqYEjUcaGGKQPVUWTUG1Nsfn6B+xsTcWQ76fNzAfibanu5uyUP23LFVN5
	 MrdCO7c40BTHsZP1+babbXDVeNX8JEuFasV8JZ7cMHaIAUAQJzejbqi62Q5BEiGipX8cm
	 b5XiNPgNmHyKMZvZd0TDgLpfENE9nmMZ5I7W8jhRRWQXpkOBPVHNuMsFp2t41XbBqlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yk8PwEiY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B4B606A31D;
	Wed,  9 Dec 2026 01:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yk8PwEiY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9284C1F0092B;
	Wed,  9 Dec 2026 01:08:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778532;
	bh=WCxVVWMyKSctaoc/fHzh7NmuD2f+Pz/NT46EOpHYOIc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yk8PwEiYzgai2c24TM+5xZiUMejxoGxTmS1U7EJ3gowgsU8YOPjp1iVxPc7BNrJ83
	 nPJkmw4pGrKblFjHZG5TZh1XrSXo8FACQY9BgzqOzNL7lHC8+RKP67R5qrZ2ve1Qrr
	 Nyxsot8sB6cO3VWQNhCMW38LufJdFQ0lobPgxyTiTBBuS0rHuwR1rAnMbYyAMxitMl
	 VaMHCfg9sZv2D5SchgtJS5vLCJxLwO+UJRab3q0Am2tChigccOi7N1coIyomj0ejPh
	 8mLods63tkfoSZ6tEkaOG+332RTYT3iY8TFOjq7FXdpZB9/KwDo5bDcW9Z/E6fvYUv
	 dFZIF0+mIG8RQ==
Message-ID: <sashiko-outbox-257758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] scsi: target: iscsi: only continue a Text command
 that is waiting for it
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tw6FzIFBlcmVzdHJlbG8=?= <tomas@solveintelligence.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, linux-rdma@vger.kernel.org
In-Reply-To: <20261209005237.41766-2-tomas@solveintelligence.com>
References: <20261209005237.41766-1-tomas@solveintelligence.com>
 <20261209005237.41766-2-tomas@solveintelligence.com>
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
Date: Wed, 09 Dec 2026 01:08:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] RDMA/isert: premature unlocked ISTATE_SENT_STATUS in
  isert_do_control_comp()
- [High] scsi: target: iscsi: ISTATE_SENT_STATUS check races with Text
  Response TX
--

commit 4b5af2895b1f15c89a4ed6a6760525370ed80cec
Author: Tom=C3=A1s Perestrelo <tomas@solveintelligence.com>

scsi: target: iscsi: only continue a Text command that is waiting for it

This commit adds iscsit_find_text_cmd_from_itt() and uses it in iscsi_targe=
t,
isert, and cxgbit so that Text Request continuations only match a Text
command in ISTATE_SENT_STATUS with a matching Target Transfer Tag and empty
payload.  It also resets targ_xfer_tag to 0xFFFFFFFF when the final Text
Response is built.

Link: https://lore.kernel.org/r/20261203-iscsi-text-double-listadd-v3-1-75d=
d3ef9ce30@jamessawyer.co.uk [1]
Link: https://lore.kernel.org/r/sashiko-outbox-247965@kernel.org [2]
Link: https://lore.kernel.org/r/sashiko-outbox-246280@kernel.org [3]
Link: https://lore.kernel.org/r/sashiko-outbox-250522@kernel.org [4]

> diff --git a/drivers/infiniband/ulp/isert/ib_isert.c b/drivers/infiniband=
/ulp/isert/ib_isert.c
> index efa8d7b7844c9..7cff1fafe649c 100644
> --- a/drivers/infiniband/ulp/isert/ib_isert.c
> +++ b/drivers/infiniband/ulp/isert/ib_isert.c
> @@ -1287,7 +1287,7 @@ isert_rx_opcode(struct isert_conn *isert_conn, stru=
ct iser_rx_desc *rx_desc,
>  		break;
>  	case ISCSI_OP_TEXT:
>  		if (be32_to_cpu(hdr->ttt) !=3D 0xFFFFFFFF)
> -			cmd =3D iscsit_find_cmd_from_itt(conn, hdr->itt);
> +			cmd =3D iscsit_find_text_cmd_from_itt(conn, hdr);
>  		else
>  			cmd =3D isert_allocate_cmd(conn, rx_desc);

[Severity: Critical]
Can using iscsit_find_text_cmd_from_itt() in iSER race with
isert_do_control_comp() and cause a use-after-free and live DMA unmap on
cmd?

iscsit_find_text_cmd_from_itt() assumes that cmd->i_state =3D=3D
ISTATE_SENT_STATUS means the previous Text Response completion and cleanup
have finished.  In iSER, isert_do_control_comp() publishes
ISTATE_SENT_STATUS without holding cmd->istate_lock and before calling
isert_completion_put():

drivers/infiniband/ulp/isert/ib_isert.c:isert_do_control_comp() {
    ...
	case ISTATE_SEND_TEXTRSP:
		cmd->i_state =3D ISTATE_SENT_STATUS;
		isert_completion_put(&isert_cmd->tx_desc, isert_cmd,
				     ib_dev, false);
		break;
    ...
}

Because Part 1 of a multi-part SendTargets response has already reached the
initiator by the time isert_do_control_comp() runs, a continuation Text
Request from a remote peer (including over an unauthenticated discovery
session) can race with it:

isert_comp_wq                  CQ / tx_thread
isert_do_control_comp()
  cmd->i_state =3D
    ISTATE_SENT_STATUS
                               isert_rx_opcode()
                                 iscsit_find_text_cmd_from_itt()
                                   cmd->i_state =3D ISTATE_SEND_TEXTRSP
                               isert_put_text_rsp()
                                 iscsit_build_text_rsp() (sets FINAL)
                                 ib_post_send() (Part 2 WR)
  isert_completion_put()
    unmaps Part 2 DMA          <-- live DMA unmap
    isert_put_cmd()
      !ISCSI_FLAG_TEXT_CONTINUE
      iscsit_release_cmd(cmd)  <-- frees active cmd
                               isert_send_done()  <-- use-after-free

When isert_put_text_rsp() builds the final part, it overwrites
isert_cmd->tx_desc.iscsi_header (clearing ISCSI_FLAG_TEXT_CONTINUE) and
maps new DMA buffers.  isert_completion_put() then unmaps Part 2's live
buffers while the HCA is reading them, and isert_put_cmd() sees the
overwritten flags and frees cmd while Part 2's Send WR is still in flight,
leading to a use-after-free and double free when isert_send_done() runs.

The unlocked write to cmd->i_state in isert_do_control_comp() is also a
data race with iscsit_find_text_cmd_from_itt() and lacks release-acquire
ordering with cmd->targ_xfer_tag.  Setting cmd->i_state under
cmd->istate_lock only after isert_completion_put() finishes its cleanup
would avoid this.

[ ... ]

> diff --git a/drivers/target/iscsi/iscsi_target_util.c b/drivers/target/is=
csi/iscsi_target_util.c
> index c1888c42afdd5..fd110089e3e80 100644
> --- a/drivers/target/iscsi/iscsi_target_util.c
> +++ b/drivers/target/iscsi/iscsi_target_util.c
> @@ -354,6 +354,45 @@ struct iscsit_cmd *iscsit_find_cmd_from_itt(
>  }
>  EXPORT_SYMBOL(iscsit_find_cmd_from_itt);
> =20
> +struct iscsit_cmd *iscsit_find_text_cmd_from_itt(struct iscsit_conn *con=
n,
> +						 struct iscsi_hdr *hdr)
> +{
> +	struct iscsit_cmd *cmd;
> +
> +	spin_lock_bh(&conn->cmd_lock);
> +	list_for_each_entry(cmd, &conn->conn_cmd_list, i_conn_node) {
> +		if (cmd->init_task_tag !=3D hdr->itt)
> +			continue;
> +
> +		spin_lock(&cmd->istate_lock);
> +		if (cmd->iscsi_opcode =3D=3D ISCSI_OP_TEXT &&
> +		    cmd->i_state =3D=3D ISTATE_SENT_STATUS &&
> +		    cmd->targ_xfer_tag =3D=3D be32_to_cpu(hdr->ttt) &&
> +		    !ntoh24(hdr->dlength)) {
> +			cmd->i_state =3D ISTATE_SEND_TEXTRSP;
> +			spin_unlock(&cmd->istate_lock);
> +			spin_unlock_bh(&conn->cmd_lock);
> +			return cmd;
> +		}
> +		spin_unlock(&cmd->istate_lock);
> +	}
> +	spin_unlock_bh(&conn->cmd_lock);
> +
> +	pr_err("Text Request ITT: 0x%08x TTT: 0x%08x does not continue a Text R=
esponse on CID: %u\n",
> +	       hdr->itt, be32_to_cpu(hdr->ttt), conn->cid);
> +	return NULL;
> +}
> +EXPORT_SYMBOL(iscsit_find_text_cmd_from_itt);

[Severity: High]
Can requiring cmd->i_state =3D=3D ISTATE_SENT_STATUS here break legitimate
multi-part SendTargets discovery across all three transports?

In TCP and cxgbit, iscsit_response_queue() transmits the partial Text
Response via iscsit_send_text_rsp() before acquiring cmd->istate_lock and
setting cmd->i_state =3D ISTATE_SENT_STATUS.  If the initiator's continuati=
on
Text Request arrives on the RX thread before that transition, this
regression rejects it and tears down the connection:

tx_thread (iscsit_response_queue) rx_thread (iscsi_target_rx_opcode)
iscsit_send_text_rsp()
  (partial Text Response on wire)
                                  initiator sends continuation
                                  iscsit_find_text_cmd_from_itt()
                                    sees ISTATE_SEND_TEXTRSP
                                    returns NULL  <-- false rejection
                                  iscsit_add_reject() -> closes conn
spin_lock_bh(&cmd->istate_lock)
cmd->i_state =3D ISTATE_SENT_STATUS
spin_unlock_bh(&cmd->istate_lock)

On iSER the race window is even wider because isert_send_done() defers the
ISTATE_SENT_STATUS update to isert_do_control_comp() on isert_comp_wq.  If
isert_recv_done() -> isert_rx_opcode() runs first,
iscsit_find_text_cmd_from_itt() returns NULL and isert_rx_opcode() returns
-EINVAL, which isert_recv_done() ignores without sending a response or
reposting rx_desc, hanging discovery and leaking the receive descriptor.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209005237.4176=
6-1-tomas@solveintelligence.com?part=3D1

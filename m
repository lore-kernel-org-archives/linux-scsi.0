Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118355;
	b=igAUlTlorIcks/IML6GaYg9FjLj/OfwGyrmsqf8le9clkyOKACkfyl7Vs9q0PMJ3/r1f
	 mBdiHhUNk6Zw3zO2NqGTLrykalDDfjoQERnntyElaE4Vd44xexFH+Y2kay5Tvzb99z18a
	 dNWE8ayhwTa3bqLL5RWvO6+Y3ZD9m+RFN+kYTJryjJZzEDvJu0BS7VVdZX9Nn5HG4hDXh
	 oJSKmNCJ4wr0mCDtC2lDq7KLb0NAfxIwk7d7S74BKeuqPlzeMDwHkPcg3onq5JJ7Y1gdD
	 sWLglJaiGZHSDAB2vFoL7wddLere29zWHCvU6/C/34o9r7MVzSvgj3VMvMEMw6XTXjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yDmOcQa2ZoFJ4qOYCiWWuedBnsCPLzNpT0GY350GN24=;
	b=P/lpCtzVh2G2iglZfnT9pyhl8LMt2ItT1NAqOTsnQZohJ1+A1eHhi7OQhcwnPf2795jZ
	 vzqPpJzXDhpcJXot2UmmQ1iWmdHuhMhj9x/Qw0mTddkWldYgUygZPAzG2LvxYTLExkLP7
	 IGbO5hlvcH/U61fbJEyUs9IhgFvddBEwdis/rtHT4zAM+8YGLjguR/HIhsoQuba3UgD7q
	 Ye6hO+9KvZsUXOZ79WSPCeoxVI80Aq3Ng4cP0eeBeXewr+Uo8KJN/ZgPigePflmVAGVni
	 hSHbdNOFPmlBfH45hImOAPukJYBctiO0Rvezzr7WbzAMlkn+qhooi3wclxa190Loyyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHwqWUUG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C170606A31A;
	Thu, 24 Dec 2026 13:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHwqWUUG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB6881F000D9;
	Thu, 24 Dec 2026 13:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118355;
	bh=yDmOcQa2ZoFJ4qOYCiWWuedBnsCPLzNpT0GY350GN24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XHwqWUUGQ7aInRQHAS+HWSemqSsRuHXifZABF7xHzpp5Sa1+gvrGWEA+SRZrJuib1
	 SxF+oy5kv5V/8lG1cCFLX9e0wySrl2mAujH/vD537NOXMESf8FOyQZzHfgZK71irLp
	 m0cUW2N7sX5ZBSC81YgfFW8PwDCsqNbjj9RdUBUao1ptTpsFNjdoU0hVIQ70AC87Gs
	 iiowl9o+YyiFnLTPzdNYg4oe0J53d48orWE3PFHgFWX7jkK1XQ1wuPgGCZXBEcXTKu
	 7zQHHNXIrBmT26GvPLbD6i49BT/BM+iUICMoPFC7eGwVfoMT0CfY5q7gOnEdZCHfXR
	 9+v+QMnAyZpeQ==
Message-ID: <sashiko-outbox-287364@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] scsi: target: iscsi: only reuse the waiting Text
 command for a continuation
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, linux-rdma@vger.kernel.org
In-Reply-To: <20261224-iscsi-text-double-listadd-v4-1-44dd6962588f@jamessawyer.co.uk>
References: <20261224-iscsi-text-double-listadd-v4-1-44dd6962588f@jamessawyer.co.uk>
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
Date: Thu, 24 Dec 2026 13:19:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] scsi: target: iscsi: iscsit_find_text_cmd() allows UAF and
  double-free
--

commit 2ca179655b5721b6a820fa087edade94cb9f87bf
Author: James Sawyer <james@jamessawyer.co.uk>

scsi: target: iscsi: only reuse the waiting Text command for a continuation

This commit adds iscsit_find_text_cmd() and uses it across iscsi_target,
isert, and cxgbit so Text continuation PDUs only match a Text command with
the expected ITT and TTT and an empty, final payload.

> diff --git a/drivers/target/iscsi/iscsi_target_util.c b/drivers/target/is=
csi/iscsi_target_util.c
> index c1888c42afdd5..e798535088a17 100644
> --- a/drivers/target/iscsi/iscsi_target_util.c
> +++ b/drivers/target/iscsi/iscsi_target_util.c
> @@ -354,6 +354,45 @@ struct iscsit_cmd *iscsit_find_cmd_from_itt(
[ ... ]
> +struct iscsit_cmd *iscsit_find_text_cmd(struct iscsit_conn *conn,
> +					struct iscsi_text *hdr)
> +{
> +	struct iscsit_cmd *cmd;
> +	u32 ttt =3D be32_to_cpu(hdr->ttt);
> +
> +	if (ntoh24(hdr->dlength) || !(hdr->flags & ISCSI_FLAG_CMD_FINAL) ||
> +	    (hdr->flags & ISCSI_FLAG_TEXT_CONTINUE)) {
> +		pr_err("Text continuation with data or without the F bit, ITT: 0x%08x =
TTT: 0x%08x\n",
> +		       hdr->itt, ttt);
> +		return NULL;
> +	}
> +
> +	spin_lock_bh(&conn->cmd_lock);
> +	list_for_each_entry(cmd, &conn->conn_cmd_list, i_conn_node) {
> +		if (cmd->init_task_tag =3D=3D hdr->itt &&
> +		    cmd->iscsi_opcode =3D=3D ISCSI_OP_TEXT &&
> +		    cmd->targ_xfer_tag =3D=3D ttt) {
> +			spin_unlock_bh(&conn->cmd_lock);
> +			return cmd;
> +		}
> +	}
> +	spin_unlock_bh(&conn->cmd_lock);

[Severity: Critical]
Can pipelined Text continuations still cause a double free or use-after-free
on the returned cmd?

iscsit_find_text_cmd() matches init_task_tag, iscsi_opcode, and
targ_xfer_tag, then drops conn->cmd_lock without checking cmd->i_state or
consuming cmd->targ_xfer_tag.

Two pipelined continuations with CmdSN > MaxCmdSN both match cmd and queue
ISTATE_REMOVE twice in iscsit_sequence_cmd().  iscsit_immediate_queue() then
calls iscsit_free_cmd(cmd, false) twice, double-freeing cmd->buf_ptr and the
session tag on an unauthenticated discovery session.

Because cmd->i_state and cmd->targ_xfer_tag are not synchronized with TX, a
pipelined continuation can also race with the previous response:

RX thread                         TX thread
iscsit_find_text_cmd()
  returns cmd (unlocked)
iscsit_setup_text_cmd()
  cmd->i_state =3D ISTATE_SEND_TEXTRSP
                                  iscsit_send_text_rsp()
                                    ...
                                    cmd->i_state =3D ISTATE_SENT_STATUS
iscsit_process_text_cmd()
  iscsit_ack_from_expstatsn()
    iscsit_free_cmd(cmd, false)
  iscsit_sequence_cmd(conn, cmd, ...)  <-- use-after-free

iscsit_build_text_rsp() also never resets cmd->targ_xfer_tag to 0xFFFFFFFF
when completed is true, leaving finished Text commands matchable until
ExpStatSN acknowledges them.

Pipelining an immediate or out-of-order CmdSN continuation with an
out-of-window CmdSN leaves dangling pointers on conn->response_queue_list or
sess->sess_ooo_cmdsn_list.  On isert, concurrent reuse also races with
isert_do_control_comp() and can re-run INIT_WORK() on isert_cmd->comp_work.

Synchronizing cmd->targ_xfer_tag and cmd->i_state under conn->cmd_lock and
cmd->istate_lock, resetting cmd->targ_xfer_tag to 0xFFFFFFFF once completed,
and atomically verifying and clearing continuation eligibility in
iscsit_find_text_cmd() would close these windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-iscsi-text=
-double-listadd-v4-1-44dd6962588f@jamessawyer.co.uk?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786718;
	b=1A2koZvxIU2hBtotBwrNYAYCQ1u9C8OEYzoTSc9BX4camqMGLQdGxu2hW5SmkQx8RjZo
	 CRDg7bbXn7BLbWnb27hKbhLSZzAkPSHhpxIK3hDoEiLCYnkPGtYWmAa9bIk484XAV7aqP
	 UtIF9ratlAL2ySwF/Qp+yVhO/7XT/opR1BLOFs8QcCV/G/sx8elphBj9/TAS6i99Bf7io
	 25ADZ82F9YHmnKuU8vjf5ccn1hfyJgYmW3jWtgTmrw2IqMeq/9X3svv6JraPydKbZjVPt
	 LVhVBUUB5uuGqetmsEo6NgqyGLW8JaAGksBVgrbUGncw55aFIY4McgRQOMhDtC40odw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786718;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N4Wce69IcF8fa2qiZfCuHs9dE4aNhb4EbdrYA19BaRY=;
	b=wxiiT/USjILLiKURrREoh9ivXlVlrQLNBgFXltrYtQV+Qb34CAWNipwSwCkbJcdeA4/M
	 DoGkz8l44FDyEdQyx8rdyYHtkcoobeHM2xsI8QvcAE0FdPcpgv0+6B8ENEbtt/yQ2fVUI
	 r3epKdUBuvDiVVy2OEEWPsh9BQVB9/E0mfYWV9uDqJiFrNOuqD+Vci0IYS69KT4RHYzV+
	 tSMq4pUyMAtkKvB0rT9b3R5zSEOPAqx9Alm8ESZEhJiwv7Dx4JqZgqRMqYnA7flzCCQ+d
	 f3LQkBKvToFqTPjwW9Z/kOONNf/tLj1u5GyrLyxq3TPn/DYVljrIzXcNhTf9BXPHP8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KR0ilUCf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53430606A31D;
	Wed,  9 Dec 2026 03:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KR0ilUCf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE20E1F00936;
	Wed,  9 Dec 2026 03:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796786717;
	bh=N4Wce69IcF8fa2qiZfCuHs9dE4aNhb4EbdrYA19BaRY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KR0ilUCfuCax6SlTO2+0GWH31Hg1/fXFqTzDfcWC3m5coeTk+AQwGqwmfZWt6sq8f
	 aESxcX3oIaCEAyzT9EPIVGlgu3dyYaP9McXB5cwxdvgpSD8IOliNeu/TljsNb9+sHL
	 1aT6DJLF9slMiSi2ZUC5ZFxbhYLNh97xgCsPIQRfLmhLVuJPkqgFL7zGf9VJ7kHzS8
	 Ft5OMD4Dc/mBkhzT5adOMHEXMKTXKbjyZ10Qaein8lvuRNw5Zwx9768/pkO5wMebe3
	 9nPfLqyvygLEDw9NU8iZtsX0Uqjzz932Lpv7ap/O5iqk5QCMgS6rDVFoyr9QvW0Y5z
	 bzdB7HJ4PpOMA==
Message-ID: <sashiko-outbox-257971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] scsi: target: iscsi: only continue a Text
 command that is waiting for it
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tw6FzIFBlcmVzdHJlbG8=?= <tomas@solveintelligence.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, linux-rdma@vger.kernel.org
In-Reply-To: <20261209025542.89773-2-tomas@solveintelligence.com>
References: <20261209025542.89773-1-tomas@solveintelligence.com>
 <20261209025542.89773-2-tomas@solveintelligence.com>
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
Date: Wed, 09 Dec 2026 03:25:17 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] RDMA/isert: isert_wait_text_part() misses smp_load_acquire()
  pairing
- [High] scsi: target: iscsi: premature ICF_TEXT_CONT_READY in
  iscsit_build_text_rsp()
- [Low] RDMA/isert: unlocked i_state and cmd_flags races on Text
  continuations
--

commit 6e47d7e96734c0d26d9b4094ec7f867e22169cc2
Author: Tom=C3=A1s Perestrelo <tomas@solveintelligence.com>

scsi: target: iscsi: only continue a Text command that is waiting for it

This commit adds iscsit_find_text_cmd_from_itt() and the ICF_TEXT_CONT_READY
and ICF_TEXT_CONT_CLAIMED flags so that continuation Text Requests only mat=
ch
a Text command awaiting continuation and claim it once.  It also adds
text_in_flight synchronization in ib_isert so the next part or removal waits
for the previous asynchronous send to complete.

Link: https://lore.kernel.org/r/20261203-iscsi-text-double-listadd-v3-1-75d=
d3ef9ce30@jamessawyer.co.uk [1]
Link: https://lore.kernel.org/r/sashiko-outbox-247965@kernel.org [2]
Link: https://lore.kernel.org/r/sashiko-outbox-246280@kernel.org [3]
Link: https://lore.kernel.org/r/sashiko-outbox-250522@kernel.org [4]

> diff --git a/drivers/infiniband/ulp/isert/ib_isert.c b/drivers/infiniband=
/ulp/isert/ib_isert.c
> index efa8d7b7844c9..222cf0cef0dbb 100644
> --- a/drivers/infiniband/ulp/isert/ib_isert.c
> +++ b/drivers/infiniband/ulp/isert/ib_isert.c

[ ... ]

> @@ -1688,6 +1688,27 @@ isert_rdma_read_done(struct ib_cq *cq, struct ib_w=
c *wc)
>  		target_execute_cmd(se_cmd);
>  }
> =20
> +/*
> + * While a Text Response part that is not the last one is in flight, a T=
ext
> + * Request may claim the command and change its i_state.  The completion=
 of
> + * that part still owns the command: it is handled as a Text Response, a=
nd
> + * nothing may build the next part or free the command before it is done.
> + */
> +static enum cmd_i_state_table
> +isert_ctrl_state(struct isert_cmd *isert_cmd)
> +{
> +	if (READ_ONCE(isert_cmd->text_in_flight))
> +		return ISTATE_SEND_TEXTRSP;
> +	return isert_cmd->iscsit_cmd->i_state;
> +}
> +
> +static int
> +isert_wait_text_part(struct isert_cmd *isert_cmd)
> +{
> +	return wait_var_event_interruptible(&isert_cmd->text_in_flight,
> +			!READ_ONCE(isert_cmd->text_in_flight));
> +}

[Severity: High]
Should isert_wait_text_part() use smp_load_acquire(&isert_cmd->text_in_flig=
ht)
instead of READ_ONCE()?

isert_do_control_comp() and the error path of isert_send_done() publish the
DMA unmap in isert_completion_put() with store_release_wake_up(), which uses
smp_store_release().  On its fast path, wait_var_event_interruptible() retu=
rns
immediately without a lock or barrier once the condition holds.

On weakly-ordered architectures such as arm64, subsequent accesses to
isert_cmd->tx_desc or cmd->buf_ptr in isert_put_text_rsp() and
isert_immediate_queue() can be reordered ahead of observing
text_in_flight =3D=3D false, racing with isert_completion_put().

[ ... ]

> @@ -1754,16 +1791,22 @@ isert_send_done(struct ib_cq *cq, struct ib_wc *w=
c)

[ ... ]

>  	isert_dbg("Cmd %p\n", isert_cmd);
> =20
> -	switch (isert_cmd->iscsit_cmd->i_state) {
> +	switch (isert_ctrl_state(isert_cmd)) {
>  	case ISTATE_SEND_TASKMGTRSP:
>  	case ISTATE_SEND_LOGOUTRSP:
>  	case ISTATE_SEND_REJECT:

[Severity: Low]
Can isert_send_done() reuse the state returned by isert_ctrl_state() when
setting isert_cmd->ctrl_counted?

Right below this switch, isert_send_done() still reads
isert_cmd->iscsit_cmd->i_state directly to compare against
ISTATE_SEND_LOGOUTRSP, which races with RX updates to cmd->i_state while
text_in_flight is true.

Separately, iscsit_handle_ooo_cmdsn() sets ICF_OOO_CMDSN in cmd->cmd_flags
without holding cmd->istate_lock, which races with the new locked checks of
cmd->cmd_flags in iscsit_response_queue() and isert_do_control_comp().

[ ... ]

> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index 124ff269b8e75..f03eb46f3f171 100644
> --- a/drivers/target/iscsi/iscsi_target.c
> +++ b/drivers/target/iscsi/iscsi_target.c
> @@ -3500,12 +3500,22 @@ iscsit_build_text_rsp(struct iscsit_cmd *cmd, str=
uct iscsit_conn *conn,
> =20
>  	if (completed) {
>  		hdr->flags =3D ISCSI_FLAG_CMD_FINAL;
> +		/* The exchange is over, no Text Request may continue it. */
> +		cmd->targ_xfer_tag =3D 0xFFFFFFFF;
>  	} else {
>  		hdr->flags =3D ISCSI_FLAG_TEXT_CONTINUE;
>  		cmd->read_data_done +=3D text_length;
>  		if (cmd->targ_xfer_tag =3D=3D 0xFFFFFFFF)
>  			cmd->targ_xfer_tag =3D session_get_next_ttt(conn->sess);
>  	}
> +
> +	/* Answer any claim; a part that is not the last may be continued. */
> +	spin_lock_bh(&cmd->istate_lock);
> +	cmd->cmd_flags &=3D ~ICF_TEXT_CONT_CLAIMED;
> +	if (!completed)
> +		cmd->cmd_flags |=3D ICF_TEXT_CONT_READY;
> +	spin_unlock_bh(&cmd->istate_lock);
> +
>  	hdr->opcode =3D ISCSI_OP_TEXT_RSP;
>  	padding =3D ((-text_length) & 3);
>  	hton24(hdr->dlength, text_length);

[Severity: High]
Isn't ICF_TEXT_CONT_READY published too early here, before the outgoing Text
Response header and transmit setup are finished?

On a multi-part SendTargets exchange of three or more parts, the initiator
already knows the ITT and TTT from the first part and can pipeline the next
continuation Text Request:

CPU0 (TX)                              CPU1 (RX)
iscsit_build_text_rsp()
  cmd->cmd_flags |=3D ICF_TEXT_CONT_READY
  spin_unlock_bh(&cmd->istate_lock)
                                       iscsit_find_text_cmd_from_itt()
                                         claims cmd
                                       iscsit_setup_text_cmd()
                                         cmd->immediate_cmd =3D ...
                                         cmd->targ_xfer_tag =3D 0xFFFFFFFF
  hdr->ttt =3D cpu_to_be32(
      cmd->targ_xfer_tag)              <-- sends 0xFFFFFFFF with C=3D1
  iscsit_increment_maxcmdsn()          <-- reads overwritten immediate_cmd

This can put the reserved 0xFFFFFFFF TTT into a non-final Text Response or
corrupt sess->max_cmd_sn accounting.  In isert_put_text_rsp(),
text_in_flight has not been set yet either.

If the pipelined request is also out of order and hits an allocation failure
in iscsit_handle_ooo_cmdsn(), iscsit_add_reject_from_cmd() overwrites
cmd->buf_ptr with a 48-byte buffer (or frees cmd) while TX is still sending
or DMA-mapping cmd->buf_ptr.

Publishing ICF_TEXT_CONT_READY only after header construction, MaxCmdSN
updates, and transport transmit preparation (including setting text_in_flig=
ht
in ib_isert) are complete would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209025542.8977=
3-1-tomas@solveintelligence.com?part=3D1

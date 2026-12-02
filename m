Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232092;
	b=SaY9/XSKCE+dvEfL83v/l2U/p39zEky/tKoampshR7Bni+Sibfp+pG9Vi6KYBWBjrHpZ
	 SV+VulUGJpulycEgSxiH/qES7cdfCiDtQUUo0PDNYe4BldTnhX8v5pyW4nITWVT5mB3JX
	 LHr6RMIKZ2+/2czPFh7OEVLJmXV13UO/AEoCNdp+DgTcNNtsWrHGi2wBNdvzOfahgy+K1
	 038vllf5kjAyss4VYOlMfDhtJV/12qyFebst9DBA+RlrZgka8y/bmtNYk5cXvhAbm0TqK
	 /VhY0TdcLZb28F7YszbtlSlIeYXjJbormuaX8lAUFcYO6+HTgxbC2Ps70d/4KD0RGvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232092;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=eu7It/7+ztNu2GQrylfmsCxzXObiUzsOffptDYgvrxk=;
	b=ExRPzCABMqW5fDkfrrCvm/kCwI19pA04WNRYPa3nwtzU+P+JhpVsWrzkaGbZWV3LjDsV
	 odUFQ+onMhd1mv9LDuco8saw5IbDWwwRqOT8NrYh6eOInWd/6DoBq4pvmhAj0VWxPuHd6
	 KbuVRDtAItEH99ooYLMtDb0qBC+scf4rxVfDuy7roCoEQXuPK4+LvZLdKiHsb9//3LdZX
	 91kIjG8x1Nyl6O2bsvaO1NRIp7Iia6IElLOPq1XPUXsU07QT8fLD5MQgrmB1Gs4IbrjP0
	 jgCG4fTT0z3Wo9HjGPSbWpAPofCRX99IRop0fiHva9xJhUdasbxLiaFmsMoCeDzK66g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDwcphea;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44081606A31A;
	Wed,  2 Dec 2026 17:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDwcphea
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B3001F000C1;
	Wed,  2 Dec 2026 17:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796232091;
	bh=eu7It/7+ztNu2GQrylfmsCxzXObiUzsOffptDYgvrxk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fDwcphea11dj1IjQOTznqdpSd0zrgsz6Dsg3pZEUH//5TyKifn0Rus6fH1x2ScSeq
	 0GcPlGCdpU43isQ97ytAYNDmj9kstC2WKVmgb/ZfnFTLzBqQFJ7PPvxImm8phiB9a8
	 PXjVKisXoYfHRyaOawoXcibnDCSMG2zAy9V7Ud+7l5a5ADUGJdcSRxzO2XZeb85laz
	 ioO+B04M1yhI43D5nFP3S2TQY13jYqVQbEAWIjZpr+EsprLP3Oh8dRKbnWwXe8u+0r
	 xOoGAX81R6e5JDRadxV/U16YTKqIqir5PZTTA4L8UW74uSMt8CoioqKQfhFQZGW13o
	 ZjJkn4oAwufYg==
Message-ID: <sashiko-outbox-246323@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 scsi-fixes 1/3] scsi: target: iscsi: Don't drop live
 command refs on SNACK Reject
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261202165734.51018-2-bugs@stellman-greene.com>
References: <20261202165734.51018-1-bugs@stellman-greene.com>
 <20261202165734.51018-2-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 17:21:31 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] scsi: target: iscsi: uninitialized ITT/TTT in
  iscsit_add_reject_common()
- [High] scsi: target: iscsi: tag pool exhaustion deadlock on repeated
  SNACK rejects
--

commit ac7c5d5e7e222ab9ec1aecbb97fae0030d00adaa
Author: Andrew Stellman <astellman@stellman-greene.com>

scsi: target: iscsi: Don't drop live command refs on SNACK Reject

This commit introduces iscsit_add_reject_keep_conn() and uses it in
iscsit_handle_r2t_snack() and iscsit_handle_recovery_datain() so that
rejected out-of-range Data and R2T SNACKs allocate a separate Reject
command and keep the connection open instead of dropping the live SCSI
command's reference.

> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index 2b4956f46c132..fbfd8a61ced51 100644
> --- a/drivers/target/iscsi/iscsi_target.c
> +++ b/drivers/target/iscsi/iscsi_target.c
> @@ -784,10 +784,8 @@ static void __exit iscsi_target_cleanup_module(void)
>  	kfree(iscsit_global);
>  }
> =20
> -int iscsit_add_reject(
> -	struct iscsit_conn *conn,
> -	u8 reason,
> -	unsigned char *buf)
> +static int iscsit_add_reject_common(struct iscsit_conn *conn, u8 reason,
> +				    unsigned char *buf, bool keep_conn)
>  {
>  	struct iscsit_cmd *cmd;
> =20
> @@ -812,10 +810,21 @@ int iscsit_add_reject(
>  	cmd->i_state =3D ISTATE_SEND_REJECT;
>  	iscsit_add_cmd_to_response_queue(cmd, conn, cmd->i_state);
> =20
> -	return -1;
> +	return keep_conn ? 0 : -1;
> +}

[Severity: Critical]
Does linking cmd onto conn->conn_cmd_list while keeping the connection
open leave cmd->init_task_tag and cmd->targ_xfer_tag at 0?

iscsit_allocate_cmd() zero-initializes cmd, and unlike target-originated
commands in iscsit_add_nopin() or iscsit_send_conn_drop_async_message(),
iscsit_add_reject_common() does not set cmd->init_task_tag =3D RESERVED_ITT,
cmd->targ_xfer_tag =3D 0xFFFFFFFF, or cmd->immediate_cmd =3D 1.  When
keep_conn is true, cmd remains on conn->conn_cmd_list until ExpStatSN
acknowledges it, so subsequent PDUs on the live connection can look it up
by TTT 0 or ITT 0.

For example, a NOP-Out with ITT =3D RESERVED_ITT and TTT =3D 0 matches the
Reject cmd in iscsit_find_cmd_from_ttt() and frees it while it is still
queued on conn->response_queue_list:

RX thread (iscsi_target_rx_thread)  TX thread (iscsi_target_tx_thread)
----------------------------------  ----------------------------------
iscsit_handle_snack()
  ...
  iscsit_add_reject_keep_conn()
    list_add_tail(&cmd->i_conn_node,
                  &conn->conn_cmd_list)
    iscsit_add_cmd_to_response_queue(
      cmd, conn, ISTATE_SEND_REJECT)

iscsit_process_nop_out() [TTT =3D 0]
  iscsit_find_cmd_from_ttt(conn, 0)
  cmd->i_state =3D ISTATE_REMOVE
  iscsit_add_cmd_to_immediate_queue()
                                    iscsit_handle_immediate_queue()
                                      iscsit_immediate_queue()
                                        /* ISTATE_REMOVE */
                                        list_del_init(&cmd->i_conn_node)
                                        iscsit_free_cmd(cmd, false)
                                    iscsit_handle_response_queue()
                                      iscsit_response_queue()
                                        /* ISTATE_SEND_REJECT */
                                        iscsit_send_reject(cmd, conn)
                                          <-- use-after-free of cmd
                                              and cmd->buf_ptr

A subsequent Text PDU with TTT !=3D 0xFFFFFFFF and ITT =3D 0 also matches t=
he
Reject cmd via iscsit_find_cmd_from_itt() in iscsi_target_rx_opcode() and
passes it to iscsit_process_text_cmd(), which re-adds cmd->i_conn_node to
conn->conn_cmd_list and corrupts the list.  In addition, because
cmd->immediate_cmd is 0, closing the connection before the Reject is
acknowledged causes iscsit_increment_maxcmdsn() to increment
sess->max_cmd_sn for a Reject PDU that consumed no CmdSN.

> diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/is=
csi/iscsi_target_erl1.c
> index 44b851e4a602d..312e0502b9f0e 100644
> --- a/drivers/target/iscsi/iscsi_target_erl1.c
> +++ b/drivers/target/iscsi/iscsi_target_erl1.c
> @@ -129,7 +129,8 @@ static int iscsit_handle_r2t_snack(
>  			" protocol error.\n", cmd->init_task_tag, begrun,
>  			(begrun + runlength), cmd->acked_data_sn);
> =20
> -		return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR, buf);
> +		return iscsit_add_reject_keep_conn(cmd->conn,
> +				ISCSI_REASON_PROTOCOL_ERROR, buf);
>  	}

[Severity: High]
Can repeated SNACK rejects exhaust se_sess->sess_tag_pool and deadlock
iscsi_target_rx_thread?

iscsit_add_reject_keep_conn() allocates a command tag via
iscsit_allocate_cmd(conn, TASK_INTERRUPTIBLE).  Once the TX thread sends
the Reject, the command moves to ISTATE_SENT_STATUS and holds its tag on
conn->conn_cmd_list until iscsit_ack_from_expstatsn() frees it on the RX
thread.

However, SNACK PDUs are not gated by the CmdSN window and
iscsit_handle_snack() does not call iscsit_ack_from_expstatsn().  Every
opcode that does call iscsit_ack_from_expstatsn() (such as
ISCSI_OP_SCSI_CMD or ISCSI_OP_NOOP_OUT) first calls
iscsit_allocate_cmd(conn, TASK_INTERRUPTIBLE) in iscsi_target_rx_opcode():

drivers/target/iscsi/iscsi_target.c:iscsi_target_rx_opcode() {
	...
	switch (hdr->opcode & ISCSI_OPCODE_MASK) {
	case ISCSI_OP_SCSI_CMD:
		cmd =3D iscsit_allocate_cmd(conn, TASK_INTERRUPTIBLE);
		if (!cmd)
			goto reject;

		ret =3D iscsit_handle_scsi_cmd(conn, cmd, buf);
	...
}

If an initiator sends enough rejected SNACKs to fill
se_sess->sess_tag_pool, the next rejected SNACK or incoming command blocks
iscsi_target_rx_thread indefinitely in iscsit_wait_for_tag(), waiting for
a tag that can only be released by iscsit_ack_from_expstatsn() running on
that same RX thread.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202165734.5101=
8-1-bugs@stellman-greene.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795894711;
	b=Iqb0brwG9iOCeqQP2KY1TZhNJp1ly+KgR8MD5zsfCUDr4IvObPIe2h0N0KRYfm39e4qq
	 LIotKuz1MwAwIAlqOaotRXpAYpZtKXpFzud0qvHXOymLXaoKjtAw1pbC+HeV8PS+VG6Nf
	 QfbNWchqmTpqxP+0i8A8O8NSZYzAnz+ct04hE71DoQmG0rz+dKePSgxFcIjBs5IdEkAH/
	 Y/UOGDavx5NhijHWBvuqJ1M/tW1qHpmAonC65wtClEw2i0yn3iZUMCHbDEnOP7hN0y8Es
	 qhVumchloKS2o0/hx7L8x6pvEK8o6pwN//l7MSxPqtG6MuodKUKXGNDU5/4ongE7xWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795894711;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MbmX4rav3Zz0nhWQrmjLnbbEqu3DaU6Gu3w0Zc4JGqI=;
	b=yY57100TeIxVM3hMeCYVFKaPGVCiMumrDBYw0tkH/bOD18IrVrsrsSH1ZseKtC91VfYS
	 C+W0fQ7hmiwUUTUfJEubBRFNqGq3/XReHdvXVOJBDBi/ha6XIcq4zfJN4WxFRIthRLrpk
	 faK9MjQfZmMYaIKA0JS0qoASnvrRFZB9Oc49ftbTde3lqiy91oKs6P2z8YCVRpPbSq7tI
	 tIZjAH3FT4SmJyx2kuqTrfFisOpyUvYcVkaCpT8VBarL4P+u1HIw/K5CGIExqbfKTJeaA
	 GyOOqBzHyCxr4Dc0Fb/w9Yu6NwVJDr823OJzmf7zVpB4quEVtOm22J3UuLNl24fBTig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuskIMSZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81469606A31C;
	Sat, 28 Nov 2026 19:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuskIMSZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37D701F000C1;
	Sat, 28 Nov 2026 19:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795894711;
	bh=MbmX4rav3Zz0nhWQrmjLnbbEqu3DaU6Gu3w0Zc4JGqI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AuskIMSZ4O/5wFcnhGug95t6R2DjssYJaVsn8V83Vh6AILUFDjpJRmg8ifIPU0UIE
	 L0UymZKoHWh/tDdHAYcONGqi35FUWJxR2Q80yTRxRLdVY2/RXgIBY1t43Z1YuYNkff
	 Xih/DaRJWYuMVdQNOqBfRusUzMJASjknfZk2VARn40Us+MfLyHhQR0MOeuoE9khSus
	 TSh33qaWSVtwOy+1kwJdnqEy9LMET5Hln/B8RzBR5JPEZ9jzLzOtgTnrCc6PxtOsos
	 pzaQhYzkAfLy3e9iKiRQ/rICNzAzPTsMoG+jR2CQv3HqzSHT92l5w+YwR9ERaDOa5W
	 9XXCf7ieK8ZEQ==
Message-ID: <sashiko-outbox-239001@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH scsi-fixes] scsi: target: iscsi: Fix UAF on an immediate
 data digest error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261128191722.30110-1-bugs@stellman-greene.com>
References: <20261128191722.30110-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 19:38:30 +0000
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
- [High] scsi: target: iscsi: UAF on teardown of retained WRITE_PENDING
  reject cmd
- [High] scsi: target: iscsi: stale ITT on retained reject cmd breaks
  Data-Out/UAF
--

commit 8f8dd4e72853eebb81ea598563061a3153ff3d89
Author: Andrew Stellman <astellman@stellman-greene.com>

scsi: target: iscsi: Fix UAF on an immediate data digest error

This commit stops queuing ISTATE_REMOVE on the immediate queue when
immediate data fails its data digest check at ErrorRecoveryLevel >=3D 1 in
iscsit_get_immediate_data() and cxgbit_get_immediate_data(), so that the
command is not freed before the queued Reject PDU is transmitted.

> diff --git a/drivers/target/iscsi/cxgbit/cxgbit_target.c b/drivers/target=
/iscsi/cxgbit/cxgbit_target.c
> index 3698f2eb097e3..445bf5439964c 100644
> --- a/drivers/target/iscsi/cxgbit/cxgbit_target.c
> +++ b/drivers/target/iscsi/cxgbit/cxgbit_target.c
> @@ -946,8 +946,8 @@ cxgbit_get_immediate_data(struct iscsit_cmd *cmd, str=
uct iscsi_scsi_req *hdr,
>  	} else if (immed_ret =3D=3D IMMEDIATE_DATA_ERL1_CRC_FAILURE) {
>  		/*
>  		 * Immediate Data failed DataCRC and ERL>=3D1,
> -		 * silently drop this PDU and let the initiator
> -		 * plug the CmdSN gap.
> +		 * reject this PDU and let the initiator plug the CmdSN gap.
> +		 * The queued Reject retains the command.
>  		 *
>  		 * FIXME: Send Unsolicited NOPIN with reserved
>  		 * TTT here to help the initiator figure out
> @@ -955,8 +955,6 @@ cxgbit_get_immediate_data(struct iscsit_cmd *cmd, str=
uct iscsi_scsi_req *hdr,
>  		 * intelligent enough to determine the missing
>  		 * CmdSN and issue a retry to plug the sequence.
>  		 */
> -		cmd->i_state =3D ISTATE_REMOVE;
> -		iscsit_add_cmd_to_immediate_queue(cmd, conn, cmd->i_state);
>  	} else /* immed_ret =3D=3D IMMEDIATE_DATA_CANNOT_RECOVER */
>  		return -1;
> =20
> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index 2b4956f46c132..8e1dec7e96510 100644
> --- a/drivers/target/iscsi/iscsi_target.c
> +++ b/drivers/target/iscsi/iscsi_target.c
> @@ -1358,8 +1358,8 @@ iscsit_get_immediate_data(struct iscsit_cmd *cmd, s=
truct iscsi_scsi_req *hdr,
>  	} else if (immed_ret =3D=3D IMMEDIATE_DATA_ERL1_CRC_FAILURE) {
>  		/*
>  		 * Immediate Data failed DataCRC and ERL>=3D1,
> -		 * silently drop this PDU and let the initiator
> -		 * plug the CmdSN gap.
> +		 * reject this PDU and let the initiator plug the CmdSN gap.
> +		 * The queued Reject retains the command.
>  		 *
>  		 * FIXME: Send Unsolicited NOPIN with reserved
>  		 * TTT here to help the initiator figure out
> @@ -1367,8 +1367,6 @@ iscsit_get_immediate_data(struct iscsit_cmd *cmd, s=
truct iscsi_scsi_req *hdr,
>  		 * intelligent enough to determine the missing
>  		 * CmdSN and issue a retry to plug the sequence.
>  		 */
> -		cmd->i_state =3D ISTATE_REMOVE;
> -		iscsit_add_cmd_to_immediate_queue(cmd, cmd->conn, cmd->i_state);
>  	} else /* immed_ret =3D=3D IMMEDIATE_DATA_CANNOT_RECOVER */
>  		return -1;

[Severity: High]
Can retaining cmd on conn->conn_cmd_list in both iscsit_get_immediate_data()
and cxgbit_get_immediate_data() cause a refcount underflow and
use-after-free if the connection closes before ExpStatSN acknowledges the
Reject?

Before immediate data is read, iscsit_setup_scsi_cmd() takes a second
reference via target_get_sess_cmd() (cmd_kref =3D 2), and
iscsit_process_scsi_cmd() -> transport_generic_new_cmd() adds cmd->se_cmd to
se_dev->queues[cpuid].state_list and sets cmd->se_cmd.t_state =3D
TRANSPORT_WRITE_PENDING.  When the immediate data CRC fails,
iscsit_reject_cmd() -> iscsit_add_reject_from_cmd() calls
target_put_sess_cmd(), dropping cmd_kref to 1 while leaving t_state as
TRANSPORT_WRITE_PENDING.

If the connection is torn down before the Reject's StatSN is acknowledged,
iscsit_release_commands_from_conn() sees t_state =3D=3D TRANSPORT_WRITE_PEN=
DING
and calls target_complete_cmd(&cmd->se_cmd, SAM_STAT_TASK_ABORTED), which
schedules target_complete_ok_work, and then calls iscsit_free_cmd(cmd, true)
in its second loop:

iscsit_release_commands_from_conn()   kworker (target_completion_wq)
  target_complete_cmd(&cmd->se_cmd, ...)
    schedule_work(&cmd->work)
                                      target_complete_ok_work()
                                        lio_queue_status()
                                          iscsit_add_cmd_to_response_queue()
                                        transport_cmd_check_stop_to_fabric()
                                          lio_check_stop_free()
                                            target_put_sess_cmd()
                                              /* cmd_kref 1 -> 0, frees cmd=
 */
  iscsit_free_cmd(cmd, true)
    transport_generic_free_cmd()
      target_put_sess_cmd()  <-- refcount underflow / use-after-free

Even if target_wait_free_cmd() sets CMD_T_STOP before
target_complete_ok_work finishes, target_complete_ok_work still queues a new
iscsi_queue_req onto conn->response_queue_list via lio_queue_status() after
the first __iscsit_free_cmd(cmd, true) has flushed the response queue.
Because cmd_kref was already 1, transport_generic_free_cmd() drops it to 0,
frees cmd, and returns rc =3D 1, so iscsit_free_cmd() skips the second
__iscsit_free_cmd(cmd, true) and leaves a dangling qr->cmd on
conn->response_queue_list that iscsit_free_queue_reqs_for_conn() later
dereferences.  In addition, because cmd->se_cmd remains on state_list, an
ABORT_TASK or LUN_RESET TMF can also find and abort it while cmd_kref is 1.

[Severity: High]
Does leaving the rejected command on conn->conn_cmd_list with its original
cmd->init_task_tag also allow subsequent Data-Out or SNACK PDUs for that ITT
to match the rejected command?

When the rejected WRITE command had F=3D0 (cmd->unsolicited_data =3D=3D 1),
iscsit_get_immediate_data() and cxgbit_get_immediate_data() skip
iscsit_set_unsolicited_dataout(cmd), leaving cmd->seq_end_offset =3D=3D 0 w=
hile
ICF_GOT_LAST_DATAOUT is unset.  If pipelined Unsolicited Data-Out PDUs from
the same first burst arrive, iscsit_find_cmd_from_itt_or_dump() matches the
retained cmd instead of dumping their payload:

drivers/target/iscsi/iscsi_target_erl0.c:iscsit_dataout_check_unsolicited_s=
equence() {
	if ((be32_to_cpu(hdr->offset) < cmd->seq_start_offset) ||
	   ((be32_to_cpu(hdr->offset) + payload_length) > cmd->seq_end_offset)) {
...
		return DATAOUT_CANNOT_RECOVER;
	}
}

Because seq_end_offset is 0, iscsit_check_dataout_hdr() returns -1 without
draining payload_length bytes from the socket, and iscsit_handle_data_out()
returns 0, leaving the unconsumed Data-Out payload in the TCP stream to be
parsed as the next iSCSI PDU header (or dropping the connection in cxgbit).

Furthermore, if a follow-up PDU for that ITT matches the retained cmd and
triggers iscsit_reject_cmd() (for example, a Data-Out PDU with offset +
payload_length > cmd->se_cmd.data_length in __iscsit_check_dataout_hdr()),
iscsit_add_reject_from_cmd() sees cmd->se_cmd.se_tfo !=3D NULL and calls
target_put_sess_cmd(&cmd->se_cmd) a second time, dropping cmd_kref from 1 to
0 and freeing cmd while it is still linked on conn->conn_cmd_list and
conn->response_queue_list.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128191722.3011=
0-1-bugs@stellman-greene.com?part=3D1

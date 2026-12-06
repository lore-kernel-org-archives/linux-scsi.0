Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576111;
	b=jRZ2PL8AUZAxSJTTos+jy7UMrcgjml0s2yJ/mxrBmKNCUNtX3U7b/KqeEym3IlSmdo/q
	 f56V/TWU4KDvNLmk3BnlYFDMfPCr+nwdvDzz577GwZ5E6ZE4sAn62WOLGw3FPe4Q/oUZB
	 K0JttGM9d0UhxQg5AmvktmfIgEm5wAwn3VqG5opK9ZjAmU+DQU+B+YAoc2hOfgBnN+gET
	 4EXrE1TkEHLHvbjsnsxlqexckjB5L/CwJn04ed48IQJ7/Fi0PsA76opYmAozNpZUF2dnk
	 MeqWNTscTKUkSIl2koxIO0M5hI6NXpRL9P1Vasg64qcFUBWXk/1mOnBZk/3M+xMMNGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576111;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sjAYh7iv6VfRPEpHGAUG757oKWqbdW0xOV8mO7OgOAY=;
	b=szhPx5iBhJuysyHpBbVggnsGqMzEyFFHT88gb4AF2930rfJctPNdj1oBM/xfftIcOj2e
	 4QWCT5dcEFA9DXzIOVjkSPhQomliQxUxhiwzSxnwrXxOHMV4VDrFvouTKRmxIql3PRGOH
	 czNCgmnuRQlcueJ2MvUCnCV8D7sHxK3vPguzHlTO2RgGkhDBCWIiSs8xMNbniT0xYK2LR
	 fq9SfQWTQuvsUtxKr7YUhndk4dxb2XMYhmbto+xgldOpRwy9HyVJnLjOtbQgvcf+nM+pR
	 1JKTBefw6AxkvILc2Qda6ZhCdcMCXBArxcHSAK4408T4Ii8QsDomdvHZ5X5lC/mm9FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJChHDht;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE6D606A31F;
	Sun,  6 Dec 2026 16:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJChHDht
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 230E71F0093B;
	Sun,  6 Dec 2026 16:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796576111;
	bh=sjAYh7iv6VfRPEpHGAUG757oKWqbdW0xOV8mO7OgOAY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MJChHDht1TJXrR/FNxxcZQUO4YTgl/Sv8ReBDpRCrHG5+LZdAHGciqbWSonA8BBWQ
	 lnHhL8V1uUzeQDroS1OBHZ5080Va+EjGKhn24Oly7po5b1N4Tg/s9J9lsF6TQrWGvQ
	 hjvpda4+Kh56Lom1RzW5DMOoilDrc0GDfTmcJZ0obwgp9/nonfTaXTtzVwnDTsB/va
	 hMNKt7YWCJBeQOpuwDeqB1g+yioPKqZcQl2IkqjIClIPbQ3x8HpsNperc6Wd7WZOEW
	 e1sMTGLrku7CAkjrnHHBQIa99JzgpW/WODOoXOs0hYWH8UYvqAxfSJ3ZYbclp9C0DB
	 acgqlbpz6n/bg==
Message-ID: <sashiko-outbox-252573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 scsi-fixes 1/3] scsi: target: iscsi: Don't drop live
 command refs on SNACK Reject
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261206163240.88044-2-bugs@stellman-greene.com>
References: <20261206163240.88044-1-bugs@stellman-greene.com>
 <20261206163240.88044-2-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:55:10 +0000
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
- [High] iscsi-target: iscsit_add_reject() on SNACK errors can deadlock
  iscsi_trx
- [Low] scsi: target: iscsi: inaccurate commit message on SNACK Reject
  ref drop
--

commit 0bcee3f4f55f116cc79323f3abece8235d727f40
Author: Andrew Stellman <astellman@stellman-greene.com>

scsi: target: iscsi: Don't drop live command refs on SNACK Reject

This commit switches the error paths in iscsit_handle_r2t_snack() and
iscsit_handle_recovery_datain() from iscsit_reject_cmd() to
iscsit_add_reject() so Reject PDUs are queued on a separate command
instead of reusing the live SCSI command.

> Out-of-range Data or R2T SNACKs make iscsit_handle_recovery_datain()
> and iscsit_handle_r2t_snack() reject a live SCSI command, dropping its
> reference during connection teardown. Queue the Reject on a separate
> command and close the connection as before.

[Severity: Low]
Is this description accurate about when the command reference is dropped?

iscsit_reject_cmd() calls iscsit_add_reject_from_cmd(), which drops the
se_cmd reference via target_put_sess_cmd() immediately during SNACK
handling while cmd stays on conn->conn_cmd_list.

Connection teardown in iscsit_release_commands_from_conn() then calls
iscsit_free_cmd() on the same command, causing a refcount underflow or
use-after-free that is not mentioned in the permanent commit log.

The patch also converts the iscsit_allocate_datain_req() failure path
(ISCSI_REASON_BOOKMARK_NO_RESOURCES) in iscsit_handle_recovery_datain(),
not just out-of-range SNACKs.

> diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/is=
csi/iscsi_target_erl1.c
> index 44b851e4a602d..20eef05400e69 100644
> --- a/drivers/target/iscsi/iscsi_target_erl1.c
> +++ b/drivers/target/iscsi/iscsi_target_erl1.c
> @@ -129,7 +129,8 @@ static int iscsit_handle_r2t_snack(
>  			" protocol error.\n", cmd->init_task_tag, begrun,
>  			(begrun + runlength), cmd->acked_data_sn);
> =20
> -		return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR, buf);
> +		return iscsit_add_reject(cmd->conn,
> +				ISCSI_REASON_PROTOCOL_ERROR, buf);
>  	}
> =20
>  	if (runlength) {
> @@ -138,7 +139,7 @@ static int iscsit_handle_r2t_snack(
>  			" with BegRun: 0x%08x, RunLength: 0x%08x, exceeds"
>  			" current R2TSN: 0x%08x, protocol error.\n",
>  			cmd->init_task_tag, begrun, runlength, cmd->r2t_sn);
> -			return iscsit_reject_cmd(cmd,
> +			return iscsit_add_reject(cmd->conn,
>  					ISCSI_REASON_BOOKMARK_INVALID, buf);
>  		}
>  		last_r2tsn =3D (begrun + runlength);
> @@ -398,7 +399,8 @@ static int iscsit_handle_recovery_datain(
>  			" protocol error.\n", cmd->init_task_tag, begrun,
>  			(begrun + runlength), cmd->acked_data_sn);
> =20
> -		return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR, buf);
> +		return iscsit_add_reject(conn,
> +				ISCSI_REASON_PROTOCOL_ERROR, buf);
>  	}
> =20
>  	/*
> @@ -409,14 +411,14 @@ static int iscsit_handle_recovery_datain(
>  		pr_err("Initiator requesting BegRun: 0x%08x, RunLength"
>  			": 0x%08x greater than maximum DataSN: 0x%08x.\n",
>  				begrun, runlength, (cmd->data_sn - 1));
> -		return iscsit_reject_cmd(cmd, ISCSI_REASON_BOOKMARK_INVALID,
> -					 buf);
> +		return iscsit_add_reject(conn,
> +				ISCSI_REASON_BOOKMARK_INVALID, buf);
>  	}
> =20
>  	dr =3D iscsit_allocate_datain_req();
>  	if (!dr)
> -		return iscsit_reject_cmd(cmd, ISCSI_REASON_BOOKMARK_NO_RESOURCES,
> -					 buf);
> +		return iscsit_add_reject(conn,
> +				ISCSI_REASON_BOOKMARK_NO_RESOURCES, buf);
> =20
>  	dr->data_sn =3D dr->begrun =3D begrun;
>  	dr->runlength =3D runlength;

[Severity: High]
Can switching these five SNACK error paths from iscsit_reject_cmd() to
iscsit_add_reject() deadlock iscsi_trx when se_sess->sess_tag_pool is
exhausted?

Unlike iscsit_reject_cmd(), iscsit_add_reject() calls
iscsit_allocate_cmd(conn, TASK_INTERRUPTIBLE) -> iscsit_wait_for_tag(),
which sleeps in schedule() until a tag is freed or a signal arrives, even
though iscsit_add_reject() always returns -1 to close the connection.

With ErrorRecoveryLevel >=3D 1, a remote initiator can exhaust all session
tags even at default_cmdsn_depth=3D1 by holding ExpStatSN fixed, sending
one completed SCSI command plus enough immediate NOP-OUTs to hold every
tag in ISTATE_SENT_STATUS, then sending a bad Data or R2T SNACK.

Once iscsi_trx blocks in iscsit_wait_for_tag(), tags cannot be freed
because iscsit_ack_from_expstatsn() runs on iscsi_trx.  Keepalive fails
too: iscsit_add_nopin() fails its TASK_RUNNING allocation without arming
nopin_response_timer or re-arming nopin_timer, and FIN/RST is ignored.

The connection and session then stay wedged until manual teardown or
reinstatement.  Passing TASK_RUNNING to iscsit_allocate_cmd() in
iscsit_add_reject(), or returning -1 directly on these SNACK error paths,
would avoid the deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206163240.8804=
4-1-bugs@stellman-greene.com?part=3D1

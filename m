Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411553;
	b=cVbM0xeE+fMe0lM3ByRQFayb7bKBxgH64c9orkoI0aMZPQSu6ZCLg2FH20Y4hYOevQvD
	 Kjs/G+wYdIpvi9sSr3VJ1RbWd6bzhpneFHrmTYJ6dH/01Tj4uR+j7KQlZDZQF2F4bUEPR
	 QH9OlXcB2MCvd0bpT45AeNt9a+y8WoOA0D6uklBtEk6EhmaI0tvTxkg+qINhwG0jEyQYC
	 DALzdb2j59fKivwbixAUbuu+/fhl6H3ESBZJgydf5tQBIQBcT7n8aVamykWSdb6YNI10E
	 1x/5rwHbyOR05VfzdfHGMxVUhn2ob/KC+4gOeXHGDMS4BVonmYfcVAYAqYGMsL/dPZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411553;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Ql347GeyQL1hp7hxYsdPKP/dxOBo/eZLu1sXYTBQhrk=;
	b=jUljc+7FE4szWYhdku++LhVfLPqXUl1/IYn/oQnmbmft/HIACcddPuLipapjPHJeKGPT
	 ttB6pVrhkgsKNQer/peBWfNvoHB0JjbxDYHe9suPL3ssM1AJgWThrKoFjXcDhpqFHtmrF
	 8OGY4kx4LD5brlwHh68TIj0ZgU6Vihz0A361uhXWnM+xwgWV1Q+U09//FGY4LDfzu4Xs7
	 6KIN6m03V+6iZ1agC9zMaa9os9aBBCSoj+rMgaKCrBMuYRSWUJkHf+e4mUbWEfAz3DGDF
	 KAJ+eJCqOMSEbjsniAuXXE+LcAY5D9Ssi8zqH36uGGmjjfO9PIL4KJKSSWUSEvwx7Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjCfMkyc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C10606A322;
	Fri,  4 Dec 2026 19:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjCfMkyc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 807931F00936;
	Fri,  4 Dec 2026 19:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796411552;
	bh=Ql347GeyQL1hp7hxYsdPKP/dxOBo/eZLu1sXYTBQhrk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HjCfMkycPen2DUNyR1Kv3V1E0oQaxb+zcyJFYkGNmR9f/KULwIIvUrg3sinvPdT53
	 jL7JQVwyc8bPrsu1rbXLyuku0YC+bFh2bst7usZAhED9KkXqFnM5vaR5mYTTlbloHe
	 AmCKByyNR9JjHdtj+mRc92GIaRMDy1qswKdWq25A/3vzsHQIv1oZrKFbCzgkRtHYLm
	 VC3JJ4FZZpVByE4EUvgxA1zxbpii9jp2/7LzC9BuyFkJ/44QTXYGqRUM0MPdGbh71Q
	 fqSb2hgDaIPY0+CIlm1i7ZOaoH2mEcKBxe9kj0FvY88M1sxA7JrPaowLEStMaxQbUo
	 nhFoo4W1V4Tow==
Message-ID: <sashiko-outbox-250507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 scsi-fixes 1/3] scsi: target: iscsi: Don't drop live
 command refs on SNACK Reject
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261204184320.71059-2-bugs@stellman-greene.com>
References: <20261204184320.71059-1-bugs@stellman-greene.com>
 <20261204184320.71059-2-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 19:12:32 +0000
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
- [High] iscsi-target: iscsit_add_reject() on SNACK errors can deadlock
  iscsi_trx
--

commit 54bafde1d196e0744177a40988397d61290fe45a
Author: Andrew Stellman <astellman@stellman-greene.com>

scsi: target: iscsi: Don't drop live command refs on SNACK Reject

This commit switches the error paths in iscsit_handle_r2t_snack() and
iscsit_handle_recovery_datain() from iscsit_reject_cmd() to
iscsit_add_reject(), so Reject PDUs are queued on a newly allocated command
instead of reusing the live SCSI command.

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
Can calling iscsit_add_reject() on these SNACK error paths deadlock the
iscsi_trx thread?

Previously, iscsit_reject_cmd() reused cmd without allocating a session tag.
iscsit_add_reject() calls iscsit_allocate_cmd(conn, TASK_INTERRUPTIBLE),
which sleeps in iscsit_wait_for_tag() when se_sess->sess_tag_pool is empty.

With ErrorRecoveryLevel >=3D 1, a remote initiator can keep ExpStatSN fixed
and fill se_sess->sess_tag_pool with ISTATE_SENT_STATUS commands (one
completed SCSI read plus immediate NOP-OUTs with non-reserved ITTs, which
bypass CmdSN checks).

If the initiator then sends an out-of-range Data or R2T SNACK for that
read's ITT, iscsi_target_rx_opcode() dispatches ISCSI_OP_SNACK without
calling iscsit_ack_from_expstatsn().  iscsi_trx then blocks in
iscsit_wait_for_tag() waiting for a tag that only iscsi_trx can free.

When conn->nopin_timer fires, iscsit_add_nopin() fails on the empty tag pool
without starting nopin_response_timer or re-arming nopin_timer.  The
connection and session stay wedged indefinitely, holding the socket and all
session tags until an administrator forces teardown.

Using TASK_RUNNING in iscsit_add_reject() (which already returns -1 to tear
down the connection when allocation fails) would avoid blocking iscsi_trx.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204184320.7105=
9-1-bugs@stellman-greene.com?part=3D1

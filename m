Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912606;
	b=a4tRGDIhWQbN9AojReOd41EL93MPtaPaXunQ/JxKggB8YQQrWFCI+kKArGQS5TEAJudf
	 LyI160p9Vo3psxEpNEIN+zead+tmSl3iynoozm/3N9m3DIgbcVat48i3mpfl/qovfl/I8
	 GaKVglov26envehcj0kWcBm2w9G/Ndnk3nhloNaJ2QaqDEup0ue2TpwZ3mVn56ZvH9lCx
	 swUreuM8L31Ib8XLHDw/rd1UtoSz6YeJxRny0VLOOlZJegpzzlnf/n0ImtKqHGVqeS2Tj
	 99H/nOsZFUm7wfRltr4l06etOmLPWWB41B1fXHNuQ82wEf/0rZombDSSxH3Sf48/O/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FyU+g/DWwoq4Dn04Sbr63nJ9NJ8LRhD+RjTUNSEyIZ0=;
	b=kfHQS0kpaMwsCY0gGD2yQmmPvjNGjZ7GBj5KJvNoJ8iL3QkZEaQCtU46ruJJSDqm7gRY
	 MxobtbaeporhifHNQHbC887sq0eKPhax77QKJDNGAX2RTnOH9Zkcx/cFIvK2lL9BKFIy2
	 2x31xAi18T2CHcEOqga2VfsS514j3Y3MnFuHpSDeu423LX++L+k8NSayAmVc1s+kMFASe
	 RmBSVmx8Cvb0ZeDlYbF/6sTWECJQxjFRQZaY7Tv7L0g+5iQX+PDHirItQtfxKerHtvKmJ
	 i7HanO6Y55ZtbFUJY37lqqhcwKilsrEzKNnAZJ4rVGErfMrGFWT/iwC1EX/LsiLgb7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfwQXtHU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C931606A323;
	Sun, 29 Nov 2026 00:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfwQXtHU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0BFC1F00899;
	Sun, 29 Nov 2026 00:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795912603;
	bh=FyU+g/DWwoq4Dn04Sbr63nJ9NJ8LRhD+RjTUNSEyIZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HfwQXtHUo+tMxugFS4n8C13RJQr4XiYpTmYvfTZdtGOViuuE2W2e3r37ZkVZwE+UH
	 iqtjyQLWft/prd0JMFCLtz12/rmoGdeFFXRhDbWapCZ4IoP2ygC54Lx3EIdyN95FSy
	 Z3+bnoNTYzCEVMcqoXWPkt8rvv0d+XI3G1NIRaBvd2zrn1NwEqTGokaYLnLakOOBBl
	 UoD1VEcbecn1zbMmw6RywueWwyBt2lcMM/47gsI2hnmAY+qOAddL/4Z3Z4eY6tLfkm
	 tfhzEbFBZ8hXFpTletSSXA7OdGIx4L0/zHuP7Ml5pk78Q0DFOA2BoUMkJGsVXJqlcp
	 3j6vaCYuDE4+A==
Message-ID: <sashiko-outbox-239199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 scsi-fixes] scsi: target: iscsi: Fix UAF on an
 immediate data digest error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261129001755.78909-1-bugs@stellman-greene.com>
References: <20261128191722.30110-1-bugs@stellman-greene.com>
 <20261129001755.78909-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 00:36:43 +0000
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
- [High] scsi: target: iscsi: UAF via zeroed tags in iscsit_add_reject()
--

commit 6dd082a26a7d6aa60cc88c1fd9d419ea3195000a
Author: Andrew Stellman <astellman@stellman-greene.com>

scsi: target: iscsi: Fix UAF on an immediate data digest error

This commit sends the DataDigest error Reject at ErrorRecoveryLevel >=3D 1
via iscsit_add_reject() using a separate command and frees the failed
WRITE command directly instead of queueing it as ISTATE_REMOVE.

> diff --git a/drivers/target/iscsi/cxgbit/cxgbit_target.c b/drivers/target=
/iscsi/cxgbit/cxgbit_target.c
> index 3698f2eb097e3..0b0a3cc3361f3 100644
> --- a/drivers/target/iscsi/cxgbit/cxgbit_target.c
> +++ b/drivers/target/iscsi/cxgbit/cxgbit_target.c
> @@ -871,7 +871,7 @@ cxgbit_handle_immediate_data(struct iscsit_cmd *cmd, =
struct iscsi_scsi_req *hdr,
>  			return IMMEDIATE_DATA_CANNOT_RECOVER;
>  		}
> =20
> -		iscsit_reject_cmd(cmd, ISCSI_REASON_DATA_DIGEST_ERROR,
> +		iscsit_add_reject(conn, ISCSI_REASON_DATA_DIGEST_ERROR,
>  				  (unsigned char *)hdr);
>  		return IMMEDIATE_DATA_ERL1_CRC_FAILURE;
>  	}

[ ... ]

> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index 2b4956f46c132..c4d114ffa5c41 100644
> --- a/drivers/target/iscsi/iscsi_target.c
> +++ b/drivers/target/iscsi/iscsi_target.c

[ ... ]

> @@ -2654,9 +2657,9 @@ static int iscsit_handle_immediate_data(
>  						(unsigned char *)hdr);
>  				return IMMEDIATE_DATA_CANNOT_RECOVER;
>  			} else {
> -				iscsit_reject_cmd(cmd,
> -						ISCSI_REASON_DATA_DIGEST_ERROR,
> -						(unsigned char *)hdr);
> +				iscsit_add_reject(conn,
> +						  ISCSI_REASON_DATA_DIGEST_ERROR,
> +						  (unsigned char *)hdr);
>  				return IMMEDIATE_DATA_ERL1_CRC_FAILURE;
>  			}
>  		} else {

[Severity: High]
Can calling iscsit_add_reject() when the connection stays up allow a
subsequent PDU to match the Reject command on conn->conn_cmd_list by its
zeroed tags and cause a use-after-free or double free?

Existing callers of iscsit_add_reject() sit on fatal paths that close the
connection right away.  Unlike iscsit_add_nopin(), iscsit_add_reject()
leaves cmd->init_task_tag and cmd->targ_xfer_tag at 0 when adding the new
command to conn->conn_cmd_list:

drivers/target/iscsi/iscsi_target.c:iscsit_add_reject() {
	cmd =3D iscsit_allocate_cmd(conn, TASK_INTERRUPTIBLE);
	if (!cmd)
		return -1;

	cmd->iscsi_opcode =3D ISCSI_OP_REJECT;
	cmd->reject_reason =3D reason;
    ...
	spin_lock_bh(&conn->cmd_lock);
	list_add_tail(&cmd->i_conn_node, &conn->conn_cmd_list);
	spin_unlock_bh(&conn->cmd_lock);

Because the connection remains active at ErrorRecoveryLevel >=3D 1 and the
Reject command stays on conn->conn_cmd_list until its StatSN is
acknowledged via ExpStatSN, a NOP-Out with ITT 0xffffffff and TTT 0 in
iscsit_process_nop_out() matches the Reject command via
iscsit_find_cmd_from_ttt(conn, 0) and queues it on the immediate queue as
ISTATE_REMOVE.  The TX thread then frees the Reject command from the
immediate queue before iscsit_response_queue() transmits cmd->buf_ptr, or
both iscsit_immediate_queue() and iscsit_ack_from_expstatsn() free it.
Any PDU looking up ITT 0 (such as a Text, Data-Out, SNACK, or ABORT_TASK
PDU) will also match the Reject command via iscsit_find_cmd_from_itt().

Initializing cmd->init_task_tag =3D RESERVED_ITT and
cmd->targ_xfer_tag =3D 0xFFFFFFFF in iscsit_add_reject(), as
iscsit_add_nopin() does, would prevent ITT and TTT lookups from matching
Reject commands.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129001755.7890=
9-1-bugs@stellman-greene.com?part=3D1

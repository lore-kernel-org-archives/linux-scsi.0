Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035774;
	b=tjjKOPvUs++/+QlN29Fosgv4xHD6LTBLLDMcNERPs0WvuTUJuLyQUFiJbGymupcp2SI1
	 yl86hRDhULcZhvQuwyPooqCfw1NfSzznqMJcJtxUf8AkJN8vWQgEZm+EC+vLD+1780+Xg
	 J2yZvg1skJBy/5RboLfrpaLTmDMtle3CNzcAn55seL5G5XmozGxRGGNbLSRsowvP9wgNj
	 o3N48S2afArDK8i+XOcRpCumN3v9iumMyo/tqfDcksVTUe2Azg7pauNJsj/JaLsUL0Hvr
	 bkJYq6pH81x1Hlbw57uHkSJkckVMMO7lg7HD8AjTxUn445iH61sF+mX//fuU/Q7oiqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035774;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4jO6qsrTSlPdNwzvyDmNKgvkEFJL0N5H4heWTUQvoa0=;
	b=UUfuybk/bca1yDnvxJNuqmWiBYfstFxrZf5owSriibK0JsJTODcFz2jhCYzYtVKmA9fH
	 usTVR0QjBusrDx5JsCfCSuhm9L3LgRznFrjhtN7rUHLZGibUOXSjiERM6cKpebrbc2e4A
	 RDXi3UIC9eUIEcmUjkQWLvnm/MsbTMSfloRGrMzMxuNI7bZziU5JgvTv22FjHKhbJF6mz
	 NuatBShvF9/ol1KWF6593pIJVlTE9JtWH1qvauhGMrGAkp5+6+7bzKhhkCw8UVO8sBlno
	 BmdYAEblsbrR6lkxIPt35VuhVIM/J0h6QxXutVwiwZvQHN+HqYsfOg/grCCuFcapb3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ktm1+VVW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C658C606A31C;
	Mon, 30 Nov 2026 10:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ktm1+VVW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3163E1F0089A;
	Mon, 30 Nov 2026 10:49:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035774;
	bh=4jO6qsrTSlPdNwzvyDmNKgvkEFJL0N5H4heWTUQvoa0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ktm1+VVWXOZFvIEwTZy4VQGuJYMgFhSwe3IO1KZWzVdAkRSK74hSVXdbbIe19jbzg
	 zrDc8MnfEFKw1B0CYVHamBEzCgVzc0eyPOSkMXoi1SWyUZp+qC3yMqidQuHbq/8a7i
	 HxUU8E3CT+rWtUfErWphrMylF8ZmZHvtG1+MiySDcMTCW+Me7uesL5PxTUoLMC3oyO
	 1qALTmK3TESh7ntYxYFQpSeoE57WkonQX/wO1TdRZX19FcpuXXl+9TApRbsb86cBBw
	 Kbqro2ymSrlKBQpSuV7yFKUS59D8CYPYT+sickcejmJvfmm3sLcp/Ufw8E5envYcPr
	 lD6zJy9WdaFjA==
Message-ID: <sashiko-outbox-240886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: target: iscsi: hold cmd_lock and istate_lock
 across status SNACK recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261130103511.1384218-1-zihengw03@163.com>
References: <20261130103511.1384218-1-zihengw03@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 10:49:33 +0000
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
- [Critical] scsi: target: iscsi: incomplete i_state check in
  iscsit_handle_status_snack()
--

commit a8d8126cd528b9066379675b5773847632704322
Author: Ziheng Wei <zihengw03@163.com>

scsi: target: iscsi: hold cmd_lock and istate_lock across status SNACK reco=
very

This commit holds conn->cmd_lock across cmd->istate_lock and response
queue insertion in iscsit_handle_status_snack(), and rejects commands in
ISTATE_REMOVE to avoid racing with iscsit_ack_from_expstatsn().

> diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/is=
csi/iscsi_target_erl1.c
> index d8ca06e697d63..22638e0919af3 100644
> --- a/drivers/target/iscsi/iscsi_target_erl1.c
> +++ b/drivers/target/iscsi/iscsi_target_erl1.c
> @@ -497,9 +497,9 @@ int iscsit_handle_status_snack(
>  				break;
>  			}
>  		}
> -		spin_unlock_bh(&conn->cmd_lock);
> =20
>  		if (!found_cmd) {
> +			spin_unlock_bh(&conn->cmd_lock);
>  			pr_err("Unable to find StatSN: 0x%08x for"
>  				" a Status SNACK, assuming this was a"
>  				" protactic SNACK for an untransmitted"
> @@ -508,9 +508,11 @@ int iscsit_handle_status_snack(
>  			continue;
>  		}
> =20
> -		spin_lock_bh(&cmd->istate_lock);
> -		if (cmd->i_state =3D=3D ISTATE_SEND_DATAIN) {
> -			spin_unlock_bh(&cmd->istate_lock);
> +		spin_lock(&cmd->istate_lock);
> +		if (cmd->i_state =3D=3D ISTATE_SEND_DATAIN ||
> +		    cmd->i_state =3D=3D ISTATE_REMOVE) {
> +			spin_unlock(&cmd->istate_lock);
> +			spin_unlock_bh(&conn->cmd_lock);
>  			pr_err("Ignoring Status SNACK for BegRun:"
>  				" 0x%08x, RunLength: 0x%08x, assuming this was"
>  				" a protactic SNACK for an untransmitted"
> @@ -518,10 +520,12 @@ int iscsit_handle_status_snack(
>  			begrun++;
>  			continue;
>  		}
> -		spin_unlock_bh(&cmd->istate_lock);
> -
>  		cmd->i_state =3D ISTATE_SEND_STATUS_RECOVERY;
> -		iscsit_add_cmd_to_response_queue(cmd, conn, cmd->i_state);
> +		spin_unlock(&cmd->istate_lock);
> +
> +		iscsit_add_cmd_to_response_queue(cmd, conn,
> +						 ISTATE_SEND_STATUS_RECOVERY);
> +		spin_unlock_bh(&conn->cmd_lock);
>  		begrun++;
>  	}

[Severity: Critical]
Should this check reject any state where cmd->i_state !=3D ISTATE_SENT_STAT=
US
instead of only ISTATE_SEND_DATAIN and ISTATE_REMOVE?

Because ISTATE_SEND_STATUS_RECOVERY is not rejected, a second Status SNACK
for the same StatSN before the TX thread drains the first entry queues cmd
onto conn->response_queue_list a second time:

RX thread                              TX thread
iscsit_handle_status_snack()
  cmd->i_state =3D ISTATE_SEND_STATUS_RECOVERY
  iscsit_add_cmd_to_response_queue(cmd, ...)  [qr1]
iscsit_handle_status_snack()
  /* i_state is ISTATE_SEND_STATUS_RECOVERY */
  iscsit_add_cmd_to_response_queue(cmd, ...)  [qr2]
                                       iscsit_response_queue() [qr1]
                                         cmd->i_state =3D ISTATE_SENT_STATUS
iscsit_ack_from_expstatsn()
  /* sees ISTATE_SENT_STATUS */
  iscsit_free_cmd(cmd, false)
                                       iscsit_response_queue() [qr2]
                                         <-- use-after-free of cmd

When the TX thread completes qr1, iscsit_response_queue() resets
cmd->i_state to ISTATE_SENT_STATUS while qr2 is still queued.  A subsequent
PDU advancing ExpStatSN then causes iscsit_ack_from_expstatsn() to call
iscsit_free_cmd(cmd, false), which skips
iscsit_remove_cmd_from_response_queue() and frees cmd while qr2 remains on
conn->response_queue_list.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130103511.1384=
218-1-zihengw03@163.com?part=3D1

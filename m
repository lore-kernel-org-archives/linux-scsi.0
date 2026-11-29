Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795968757;
	b=TgduH+Ctgo+Se1c0ttBeonjVpQo3B6xZxAQRDs1UpiPJDWM708mzwoYUf+lzdJGnkA24
	 n2M1hAVSGIdhfFuLu64cjWBm8KztOOJSWhguIJTRCFUeQ8sp/yH9DHeiAKUc2bJGB//Zh
	 j4ByXIE3MrKboI46wwHcn+8esgX6lLCM2uueheeAST/4ciKNsmQtW7GXjOxnwhn6wz7D+
	 ijEU6qSmvTNGtAHWSlMc+RFEMhjZeuDAcJdoy77T88s9UBAqTOvGvF/pOrQZLYVixj1AB
	 PNJE+2cSBYFNwVP69s/8YNA0+fK62quS0v+VoLpqN9wXpp4P1XPN9bhtLu1+1eR30/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Jj9rJ5FEdmgN23n9F8nvsa2lzwuL/gNTpQUrWfwhE4k=;
	b=CHPlPHa3IwS0tjmHmPkKGbehGaAWqLbjMQm6eHbDpXEnxtlgU4lsD6auMH5wNfJhmxNX
	 vi5RmXGHNbzwl17mG0kYRQ6Ms/EsU2oPZTt0EnNKKV89hT3+/NlQdFM/Rh1AdXuzMTwEN
	 dNaD6QHZjp6kNg94IteXnf6z24xM7IWk0qg8/dtca8h1VmyFxmI3rhz1wrpRSzPYN9z5z
	 wzeVuE5G78ZCEv90LGoFfOz8T4qtAyK4ALTOFeqIIaiySwVOeLnsUoP7WK1Gu2+BfFs/+
	 laTivp3ofLA6fBVVQ3bwZ2ejvAMsR7TiI6o+HZ/Zy7mhB4VXTIZESOuwctGmXydhEUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Yypr/Cfd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6232B606A31C;
	Sun, 29 Nov 2026 16:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yypr/Cfd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA7B71F000C1;
	Sun, 29 Nov 2026 16:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795968756;
	bh=Jj9rJ5FEdmgN23n9F8nvsa2lzwuL/gNTpQUrWfwhE4k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yypr/CfdOjWyaBtRPzDIftxxsIOG/qV+BJFAnXWIFMnmV0cdfDu9OZxGmqkU9DL7d
	 VaAEh5Ccomh5PhO1MuRA7KY6rs/t5Gqre2Mw9aVU+Uyf38A86qskxjDIOEFDIUi8VO
	 BIGPKcbhwp0al5TDlIFem5ZoR9TrQn8NpY/taFijgCdPadMnIn1L89r0KOwt8wjGOE
	 oDqvbz8mo88VnTVTlhuA0hPVFPIa5zgreXL4655qrN9Hj7d9ETj2kG95AV7yjjwL7x
	 orcp4IrmywzO0/c/UzvDPzDRZMDtdQDoztb2xTB69fODFaQ/Z7ymFg5b6mrf5+Rs5B
	 QjLX9Fmf9/nCw==
Message-ID: <sashiko-outbox-239780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 scsi-fixes 2/2] scsi: target: iscsi: Fix UAF on an
 immediate data digest error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261129155252.2217-2-bugs@stellman-greene.com>
References: <20261129001755.78909-1-bugs@stellman-greene.com>
 <20261129155252.2217-1-bugs@stellman-greene.com>
 <20261129155252.2217-2-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 16:12:36 +0000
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
- [High] scsi: target: iscsi: RX thread self-deadlock in
  iscsit_add_reject()
--

commit ee60b35a65525f8ccfdd012ce8a26204ba7f7593
Author: Andrew Stellman <astellman@stellman-greene.com>

scsi: target: iscsi: Fix UAF on an immediate data digest error

This commit fixes a use-after-free on immediate data digest errors at
ErrorRecoveryLevel >=3D 1 by sending the Reject PDU with iscsit_add_reject()
and freeing the failed WRITE command directly in the RX thread.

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
> @@ -946,8 +946,8 @@ cxgbit_get_immediate_data(struct iscsit_cmd *cmd, str=
uct iscsi_scsi_req *hdr,
>  	} else if (immed_ret =3D=3D IMMEDIATE_DATA_ERL1_CRC_FAILURE) {
>  		/*
>  		 * Immediate Data failed DataCRC and ERL>=3D1,
> -		 * silently drop this PDU and let the initiator
> -		 * plug the CmdSN gap.
> +		 * reject this PDU and let the initiator plug the CmdSN gap.
> +		 * The Reject uses a separate command, so this WRITE can be freed.
>  		 *
>  		 * FIXME: Send Unsolicited NOPIN with reserved
>  		 * TTT here to help the initiator figure out
> @@ -955,8 +955,11 @@ cxgbit_get_immediate_data(struct iscsit_cmd *cmd, st=
ruct iscsi_scsi_req *hdr,
>  		 * intelligent enough to determine the missing
>  		 * CmdSN and issue a retry to plug the sequence.
>  		 */
> -		cmd->i_state =3D ISTATE_REMOVE;
> -		iscsit_add_cmd_to_immediate_queue(cmd, conn, cmd->i_state);
> +		spin_lock_bh(&conn->cmd_lock);
> +		list_del_init(&cmd->i_conn_node);
> +		spin_unlock_bh(&conn->cmd_lock);
> +		target_put_sess_cmd(&cmd->se_cmd);
> +		iscsit_free_cmd(cmd, false);
>  	} else /* immed_ret =3D=3D IMMEDIATE_DATA_CANNOT_RECOVER */
>  		return -1;
> =20
> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index 359c66d1051ab..fafd3d31a2a5d 100644
> --- a/drivers/target/iscsi/iscsi_target.c
> +++ b/drivers/target/iscsi/iscsi_target.c
> @@ -1360,8 +1360,8 @@ iscsit_get_immediate_data(struct iscsit_cmd *cmd, s=
truct iscsi_scsi_req *hdr,
>  	} else if (immed_ret =3D=3D IMMEDIATE_DATA_ERL1_CRC_FAILURE) {
>  		/*
>  		 * Immediate Data failed DataCRC and ERL>=3D1,
> -		 * silently drop this PDU and let the initiator
> -		 * plug the CmdSN gap.
> +		 * reject this PDU and let the initiator plug the CmdSN gap.
> +		 * The Reject uses a separate command, so this WRITE can be freed.
>  		 *
>  		 * FIXME: Send Unsolicited NOPIN with reserved
>  		 * TTT here to help the initiator figure out
> @@ -1369,8 +1369,11 @@ iscsit_get_immediate_data(struct iscsit_cmd *cmd, =
struct iscsi_scsi_req *hdr,
>  		 * intelligent enough to determine the missing
>  		 * CmdSN and issue a retry to plug the sequence.
>  		 */
> -		cmd->i_state =3D ISTATE_REMOVE;
> -		iscsit_add_cmd_to_immediate_queue(cmd, cmd->conn, cmd->i_state);
> +		spin_lock_bh(&cmd->conn->cmd_lock);
> +		list_del_init(&cmd->i_conn_node);
> +		spin_unlock_bh(&cmd->conn->cmd_lock);
> +		target_put_sess_cmd(&cmd->se_cmd);
> +		iscsit_free_cmd(cmd, false);
>  	} else /* immed_ret =3D=3D IMMEDIATE_DATA_CANNOT_RECOVER */
>  		return -1;
> =20
> @@ -2656,9 +2659,9 @@ static int iscsit_handle_immediate_data(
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
Can calling iscsit_add_reject() before freeing cmd deadlock the RX thread
in iscsit_wait_for_tag()?

iscsit_add_reject() calls iscsit_allocate_cmd(conn, TASK_INTERRUPTIBLE) to
allocate a new command tag from se_sess->sess_tag_pool while the failed
WRITE cmd still holds its own tag until iscsit_get_immediate_data() (or
cxgbit_get_immediate_data()) frees it.  If cmd took the last available tag
in se_sess->sess_tag_pool, and the remaining tags are held by commands
waiting for the RX thread to process subsequent PDUs (for example, sent
responses awaiting ExpStatSN acknowledgement via
iscsit_ack_from_expstatsn(), or multi-PDU WRITEs awaiting Data-Out PDUs),
the RX thread sleeps in iscsit_wait_for_tag() and cannot make progress to
free cmd or read the PDUs needed to release other tags.

Freeing cmd in iscsit_get_immediate_data() and cxgbit_get_immediate_data()
before calling iscsit_add_reject() would return its tag to
se_sess->sess_tag_pool first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129155252.2217=
-1-bugs@stellman-greene.com?part=3D2

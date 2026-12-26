Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798246348;
	b=XDBPkYDUoQTz4AaRerYUGEM70pfFddvje+yJaOv6Gss7IoDppa7StExYwOuAPVwQYfbs
	 MGfTQqiF6uN1juumMpPAA6D+hJLTCd0bHhuYUK3fTAXJncRoUpitDFo2arMaoafz+GE/H
	 F+ZoUkBUOheV3SatvZzZyALp8pzFH9YRg6XCLA6wbq2El3QtxX9TpkAP6jfW0iul1fEU3
	 G1mAHxSnpxA7K5pAN8gMq2+Og/WxGOhb2xK8JuO6b5yfCAvc8H9PhuoDGYbZqADLjUSsj
	 eDgErKJUfNxWA9UmErDXN7n3JFCIFQE9BS2kTpkYvzWKySZmgHyfR6sUGIfzbDh6OsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798246348;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K0LMes5qcxrPyQqRIj8d0TzoN0oraM3UZaIu0K7kMNU=;
	b=M4tQeGsoljIH/eRt6+SY246Bn+IQJw+j/9ciQK8xcCDUY08ldC3FcWYmP4eEMxHPnBGX
	 /hIwDEexIAAlDRonOSnHTPuCsv3ALjLKM6G0/PyrXGwf2O5xFmSmqd5n8oLScQ36H1d0a
	 0sSr0R0ZlKMZg++WcWao9Je27uLBZWWqU3W5v5CJ/YKY2Ae+sXSHsLBrD8inulWHL1tQR
	 0eVsn8D7Tmh3hidNq2NRJIKtc1zA6M2aNnF2cC3+r601Rw7WBhSfKvaTDBxOHc3Vyb0lp
	 z2LpCNAHaVWFhYFzO2VJjda/LsLu5L/pX9JgNY8IDU44jTZIuAoCFvuZ71jU6k8h6OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1dWqqW6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B8F1606A31A;
	Sat, 26 Dec 2026 00:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1dWqqW6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5E51F000DA;
	Sat, 26 Dec 2026 00:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798246347;
	bh=K0LMes5qcxrPyQqRIj8d0TzoN0oraM3UZaIu0K7kMNU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F1dWqqW6vTCNORARx1a54VzZWyG5k8HixZwYonFTWGxWBN2zF4/TN7QcrEaLgZXS9
	 nw2exSfXrmoZa5eRe5vAk3eqZ7uYGi+qmYeRJaspyTMv9upkxat9kxxwwNDmqUfmFp
	 yeW6ZgxI/V1R+bXQfN72M0jFr9YqF90bTlvgBe5wf6kwFj8EkvizcgzpNIQY1D3NnK
	 5XM0cJ6oPy+gQigf6HC/Jkh9UGk8znwsNxS0P0De2YvrK4Ypbbi5/2C4edWM9mzrvO
	 XUXGSd15biWhU9HCRPbezfL1FHma6yYw0QpORUDnSkO/i9tZp09/tIv9VOmgLtNBAa
	 5snL+g2PCjGSw==
Message-ID: <sashiko-outbox-288572@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] scsi: target: sbc: Reject UNMAP without a
 data-out buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ciro Iriarte" <ciro.iriarte+software@gmail.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <495a9fc6-c06b-4c15-ad4c-05ba229126bf@gmail.com>
References: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
 <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
 <495a9fc6-c06b-4c15-ad4c-05ba229126bf@gmail.com>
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
Date: Sat, 26 Dec 2026 00:52:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: target: sbc_parse_cdb() skips UNMAP direction check when
  size is zero
--

commit 1b168c80c05132a71c19ff1ad2418345ea5a61c5
Author: Ciro Iriarte <ciro.iriarte+software@gmail.com>

scsi: target: sbc: Reject UNMAP without a data-out buffer

This commit adds a check in sbc_parse_cdb() to reject UNMAP commands with
a non-zero parameter list length when the data direction is not
DMA_TO_DEVICE.

> diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_cor=
e_sbc.c
> index d50be66d32b95..a6b6cc0112e72 100644
> --- a/drivers/target/target_core_sbc.c
> +++ b/drivers/target/target_core_sbc.c
> @@ -1041,6 +1041,14 @@ sbc_parse_cdb(struct se_cmd *cmd, struct exec_cmd_=
ops *ops)
>  			return TCM_UNSUPPORTED_SCSI_OPCODE;
>  		}
>  		size =3D get_unaligned_be16(&cdb[7]);
> +		/*
> +		 * A parameter list must come from the initiator.  Check before
> +		 * core sets up or clears a data buffer for the command.
> +		 */
> +		if (size && cmd->data_direction !=3D DMA_TO_DEVICE) {
> +			pr_warn_ratelimited("UNMAP without a data-out buffer\n");
> +			return TCM_INVALID_FIELD_IN_COMMAND_IU;
> +		}

[Severity: High]
Can gating this check on a non-zero size allow an UNMAP with a zero
parameter list length to bypass direction validation and still execute?

In xen-scsiback, prepare_pending_reqs() accepts DMA_NONE or
DMA_BIDIRECTIONAL with mapped grant pages and a non-zero data_length.
Because target_cmd_size_check() only truncates cmd->data_length on
underflow for DMA_FROM_DEVICE, cmd->data_length stays non-zero.

sbc_execute_unmap() checks cmd->data_length rather than the CDB parameter
list length, so it parses the guest buffer and calls ops->execute_unmap().
Since transport_lookup_cmd_lun() only enforces read-only LUN access for
DMA_TO_DEVICE, this discards blocks even on a read-only LUN.

When DMA_BIDIRECTIONAL is used, target_complete_ok_work() hits its default
branch without calling queue_status() or queue_data_in(), stalling
completion and leaking TARGET_SCF_ACK_KREF.

When DMA_FROM_DEVICE is used with size 0, __target_submit() still zeroes
the first scatterlist page if t_data_nents is non-zero, and
core_scsi3_pr_seq_non_holder() lets the command pass a Write Exclusive
reservation as a read.

Should this reject UNMAP whenever cmd->data_direction !=3D DMA_TO_DEVICE &&
(size || cmd->data_length || cmd->data_direction !=3D DMA_NONE)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/7a36a63f-cdf0-4453-=
9243-0214b6a0b8fd@gmail.com?part=3D2

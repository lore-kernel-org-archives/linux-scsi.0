Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893986;
	b=2RH08h6eNQx2RJBbju7vocyjYIVPCAJ0sAdvpB3DfGG/xXxTUvFoDWdAdyIxR7gX5eH6
	 TAZYhhdSAguWkUAPv077xqytScTJSW8H3siqCLf8DyY17LWPcj2kNTROZVemgsLVK12BD
	 NteRVX+D6j/zOYx73DT7Z2pgi4+BMM/73T35D+56AcoKZD2XXTxTkIlGTE6zi+WXyJskk
	 Wkw14abR0FdoB9ACp8RElCVMMAZnN8BuS1UWqgK23Fq8v1QcUv/vQT7ieFgYZfWZ6Tjap
	 PyIGvECn63hRgbPItKMnJNCGw/E1RrNYc6S441akzB8h+dS7IIRNO/qpawBZLi0PP2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893986;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/JUwE1OJZWoffnm2Yd/UiIv/YJNswHoXqh+VhIgtCqw=;
	b=Es7gvPSO1yPwdoFF4Urf70nDBRzRLLBRS1o338XsEz7pB/8R+Q/uDQ8DBFz1H8migpe0
	 Gle2JU4M6bHLhLbUNtbUQalwlDhWVMN3BewppjavYWeDEii5lCUEkpr2ZfraeVkr8a41t
	 Bk1A1GonDYDAJrBcKS9jJk4OJ+/Nsm0RfFYuaO2JMGMk5ydmWJmCAusB5t3Wi/HgZscNB
	 fkZC/wId2AUp8UmU+pANmjMgxoQnNLEZcdC7TFYgb1rYLRjSVmS0kHERnRwGBP7ZNG5vJ
	 wJ22j/NuKL1eGKn/VhXkDZ99nnJsz44u6MhyCqmiRDSyy6UqENbe9bbXnW6DMKQBWpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WriOcgLZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEE3606A31C;
	Sat, 28 Nov 2026 19:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WriOcgLZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD3211F00897;
	Sat, 28 Nov 2026 19:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795893986;
	bh=/JUwE1OJZWoffnm2Yd/UiIv/YJNswHoXqh+VhIgtCqw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WriOcgLZnMChUjOjChCJjfOfzr+vO7kSmD6xLQYyZ1VDR6X56s3XAV2Mb/FXfTAGD
	 hOm+/E3ba3kdD6u7wA0wlLB2DZGa7Av02iQLFaFHFqPfY4XnjrV6TEyWaxJmxLC6Zy
	 jZpP70fhZTk8ClnkUJEPQkUgjtryH+Y1egKpN4OzsXbCvC7UdaTH8YnmcTYOTVqzVt
	 fMR+bjV0ULjG6VejUMu6iE9FQPMDuLoHLdvmgYJFYMpx4/dxy90G5hHRU4jaBXSZYM
	 VC3d42crAZJyCJp2mwu2Au9vIzh4mWXgttTiR8wORqAX5VqaOAtngSsII9VmxrEc2F
	 p48OvUjuV8DMA==
Message-ID: <sashiko-outbox-238994@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH scsi-fixes] scsi: target: iscsi: Fix the Discovery
 session opcode check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261128191735.30260-1-bugs@stellman-greene.com>
References: <20261128191735.30260-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 19:26:25 +0000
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
- [Medium] scsi: target: iscsi: bogus Reject on HeaderDigest error in
  iscsit_get_rx_pdu()
--

commit 1fd1145d67663e7038dd80d77ad570d438916435
Author: Andrew Stellman <astellman@stellman-greene.com>

scsi: target: iscsi: Fix the Discovery session opcode check

This commit replaces the bitwise opcode checks for Discovery sessions in
iscsit_get_rx_pdu() and cxgbit_rx_opcode() with equality checks against
ISCSI_OP_TEXT and ISCSI_OP_LOGOUT.

> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index 2b4956f46c132..3f56c5495821e 100644
> --- a/drivers/target/iscsi/iscsi_target.c
> +++ b/drivers/target/iscsi/iscsi_target.c
> @@ -4088,8 +4088,7 @@ static void iscsit_get_rx_pdu(struct iscsit_conn *c=
onn)
>  		opcode =3D buffer[0] & ISCSI_OPCODE_MASK;
> =20
>  		if (conn->sess->sess_ops->SessionType &&
> -		   ((!(opcode & ISCSI_OP_TEXT)) ||
> -		    (!(opcode & ISCSI_OP_LOGOUT)))) {
> +		    opcode !=3D ISCSI_OP_TEXT && opcode !=3D ISCSI_OP_LOGOUT) {
>  			pr_err("Received illegal iSCSI Opcode: 0x%02x"
>  			" while in Discovery Session, rejecting.\n", opcode);
>  			iscsit_add_reject(conn, ISCSI_REASON_PROTOCOL_ERROR,

[Severity: Medium]
On a HeaderDigest CRC32C failure in a Discovery session, does this cause
iscsit_get_rx_pdu() to queue a Reject PDU containing the synthetic 0xff
buffer instead of dropping the connection in iscsi_target_rx_opcode()?

Just above this check, the HeaderDigest error path overwrites buffer:

drivers/target/iscsi/iscsi_target.c:iscsit_get_rx_pdu() {
    ...
			if (digest !=3D checksum) {
				pr_err("HeaderDigest CRC32C failed,"
					" received 0x%08x, computed 0x%08x\n",
					digest, checksum);
				/*
				 * Set the PDU to 0xff so it will intentionally
				 * hit default in the switch below.
				 */
				memset(buffer, 0xff, ISCSI_HDR_LEN);
				atomic_long_inc(&conn->sess->conn_digest_errors);
    ...
}

Previously, the resulting opcode 0x3f passed the bitwise check (since bit
0x04 was set) and reached the default case in iscsi_target_rx_opcode().
With the equality check, a digest failure in a Discovery session hits this
branch, logs a bogus illegal opcode 0x3f error, and passes the all-0xff
buffer to iscsit_add_reject().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128191735.3026=
0-1-bugs@stellman-greene.com?part=3D1

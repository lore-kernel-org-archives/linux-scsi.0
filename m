Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935585;
	b=uZvKZYuyy1cZ51uFb4ECG5WDwpRiak+Oq0nh5eD+fNzzECq260riQuWihYZQHtW4yJb/
	 mhCTqZcaGFZQ2HfTxwi3lTSC6SQnc2KuDjOLu1/28xIGw84rXKFK6dnn9meTlf+fMajCN
	 H4BMMptFwVm78dGS6gfyqgB1tRK0/+1cmkBDfIEbwSoHdkChdTMjZ9KiXcj69ETugMPXr
	 w65XIGjgC9BTImM3GwowrleBpFbTpPBVuAaH8loAflGI3S6Jc/U0U7pOpcJ9oDXfjbIWK
	 W80puSW+483Vvom4DDHHVi89AG6+kyIH49hPmkUxll/l0EPgIuspnWdQUtuZk27lucA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935585;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jdqSlUxNbNicJV8xKh4j9OVsU0kONEdyh4ySzolOu0g=;
	b=YSpgoZ84FbbeFUD2OhiM8ESDGvZ7JUiT5HwzZMWdzDLmOzFHKAiNvZuo8B3wI6wRFJlR
	 jtPclypPOIcijJ3Oy/YuEEsgGkRAN946sVbmseSq7N5PhDjv4E8pFGDRtuAGkEtY0/4Jk
	 HRw0D+zoDEaIKSFrR2u5ZoLNIhQ1x0arUWVn+/3sTDPH6aIRuvEY2cAIZ3wEHArRN+3az
	 tnNeciLRRa0gs2TwcRB5oHiB3YXJnzAm5nhxNkXflrUqef7uYVUxItRVg3VRa9DyUi/+Y
	 Rtb0dX2VxQkgqi1h1+poZ9AyMQEsmFx7X6ayEx7K5RPx7sPrJGNhSqkGHcVN9f/E0VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRbuxEWu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70853606A31A;
	Tue, 22 Dec 2026 10:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRbuxEWu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE4831F000D9;
	Tue, 22 Dec 2026 10:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935585;
	bh=jdqSlUxNbNicJV8xKh4j9OVsU0kONEdyh4ySzolOu0g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VRbuxEWuiG/WahMJq/BZ1BJ40wNXLBZ+2x6SpmMz95Wny02tttzUjqQaBFCPI6jeY
	 TAAtuc+om7TFX7VLH67OZCTYQWMZa0Hzt13BO4mhA3UhyfEnd+qK/rUEaFF6pZPLQO
	 2gc72xd4hQbOce60IkxDgpHWI+eCTUxACMaY4qEuZ8n74Ej+YNv+0f0sCsXcmSNI3X
	 vHSmVrkhs+0sETiLI76KIX+tSt6M5uMrZXNXtRjsq9KylfN2FP1idTo5AqAeFxhBXr
	 2xA1k8ZobTeB/8ekZ0BxEfuuUnBmk5igtpzmK+OGZlLhNwqc89TxQD57a20isQRjbr
	 imriWyw2W8Lyw==
Message-ID: <sashiko-outbox-284140@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] scsi: target: iscsi: Don't size the iovec array
 from the EDTL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sujal Tuladhar" <sujaltuladhar1231@gmail.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261222101652.24000-3-sujaltuladhar1231@gmail.com>
References: <20261222101652.24000-1-sujaltuladhar1231@gmail.com>
 <20261222101652.24000-3-sujaltuladhar1231@gmail.com>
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
Date: Tue, 22 Dec 2026 10:33:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iscsi-target: order-5 kzalloc_objs() cap in
  iscsit_allocate_iovecs()
--

commit 4f850035f1c087390a764a146e8869abcd5a36d7
Author: Sujal Tuladhar <sujaltuladhar1231@gmail.com>

scsi: target: iscsi: Don't size the iovec array from the EDTL

This commit caps the kvec array allocated in iscsit_allocate_iovecs() at the
number of pages needed for ISCSI_MAX_MAX_RECV_SEG_LEN plus one, instead of
sizing it directly from the initiator's Expected Data Transfer Length.

> diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/i=
scsi_target.c
> index c384e764947f8..d5226462c5d38 100644
> --- a/drivers/target/iscsi/iscsi_target.c
> +++ b/drivers/target/iscsi/iscsi_target.c
> @@ -980,6 +980,15 @@ static int iscsit_allocate_iovecs(struct iscsit_cmd =
*cmd)
>  {
>  	u32 iov_count =3D max(1UL, DIV_ROUND_UP(cmd->se_cmd.data_length, PAGE_S=
IZE));
> =20
> +	/*
> +	 * The iovecs map the data segment of one PDU at a time, and a data
> +	 * segment is at most ISCSI_MAX_MAX_RECV_SEG_LEN bytes long. data_length
> +	 * is the initiator's Expected Data Transfer Length and can be just und=
er
> +	 * 4 GiB, so don't size the array from it alone. The extra entry is for
> +	 * a segment that does not start on a page boundary.
> +	 */
> +	iov_count =3D min_t(u32, iov_count,
> +			  DIV_ROUND_UP(ISCSI_MAX_MAX_RECV_SEG_LEN, PAGE_SIZE) + 1);
>  	iov_count +=3D ISCSI_IOV_DATA_BUFFER;
>  	cmd->iov_data =3D kzalloc_objs(*cmd->iov_data, iov_count);

[Severity: Medium]
Can this cap still force an order-5 contiguous allocation on the RX thread?

On 64-bit 4 KiB-page kernels, DIV_ROUND_UP(ISCSI_MAX_MAX_RECV_SEG_LEN,
PAGE_SIZE) + 1 + ISCSI_IOV_DATA_BUFFER is 4102 kvecs (65632 bytes).  That
exceeds order-4 (65536 bytes) by 96 bytes and requires an order-5 (128 KiB,
above PAGE_ALLOC_COSTLY_ORDER) contiguous GFP_KERNEL allocation.

iscsit_handle_scsi_cmd() calls this synchronously on iscsi_target_rx_thread
for every SCSI Command PDU.  Under fragmented memory, commands with an EDTL
of 16 MiB or more can stall the RX thread in compaction, waste nearly 64 KiB
per allocation, and trigger spurious -ENOMEM rejections.

Bounding iov_count by the connection's negotiated MaxXmitDataSegmentLength
or MaxRecvDataSegmentLength (as iscsit_determine_counts_for_list() does)
and switching cmd->iov_data to kvzalloc_objs() with kvfree() in
iscsit_release_cmd() would avoid high-order contiguous allocation stalls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222101652.2400=
0-1-sujaltuladhar1231@gmail.com?part=3D2

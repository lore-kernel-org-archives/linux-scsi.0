Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022097;
	b=zdl2uFMBM5W1fksI7RsLtFE6I45lv2/RHR/jKB5LDd7o1OMCOseVysJvmb1vl4draTjy
	 9iORwTT0i5h/R+nIGuaBFU2bfe7M+ZAECvv1rjzt+B9eEH4YcdhBS6dgRbZ6PEfdXGpaV
	 0ovL0fYmitXgeue4+Rw5gcjctjujHosMVfJRwEZ0SqQMTTw/B7aP6RjtBdo6PkhStTBvY
	 jQlE+YSKe6HXZ7obC2+pY4LZFbvsvTi1MfcGED8R2QskHsxq1CtdGD7vPm6derxVwuPz6
	 fw+l08QPCv36kK8RVJX9l72XuyWTZbIJbZFh1e/FIaOQcK9mzaDcVFOLN80Ec7u9yYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TdTazYq2jliAjKBZvSh+738dWm2UP0ZoGkOqMRAkm3I=;
	b=LiIz+BvH6vVsO05WnT9hYXzYC57T9Su4MTHCRKsTYRsT5wimU6dV4kOzwY6Oj3eZFClS
	 7pccoxbywLjVDJGu/EGKgauX1J6nRYZVFWHGaGdloM348YhjRh0s8ksouPLIttiBn5kmk
	 jOlytY7cRi5brK1qINOh9T2IDJvoVIpO0ZoiaE37HXv6vqgXkULUX49g18BtNZcUKkygQ
	 kx5uUnqHOUrMJt6vC/SG4n8H0S4VRilehApLKGvXkecIkNoTpz7mGD7UcoL1c5a0tbbO7
	 Ar3B5Qya8Ihv5eNjRzt/CrHTFU40QRz8Ov2lbRLnFoVo9tg9KzjkzlKtR4TaEaS3baA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddCTuQ8v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CA8606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddCTuQ8v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A14A71F000DB;
	Wed, 23 Dec 2026 10:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022097;
	bh=TdTazYq2jliAjKBZvSh+738dWm2UP0ZoGkOqMRAkm3I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ddCTuQ8vmdgN2QHQzoXH/XjM0uq9igaBKJJaatjQjxRT1LlNQm04KpsWAHCAe2TlZ
	 gqYAhQ26EXhJcJ32WKrOSY0Y+LW79CmhHqsCeXa1UREww6MHit4a3WGS2RmerwQcni
	 MKsPz5B0QbAELX7I1aREPXrJnJPIPEaTIbIhG4nbla8Czq+YlzsZqtjpl9ffuLjlD0
	 XluzhHO7CANz2wWo6ZSjmwKKeoQVkWtWluhMc43BllwBJu03Yejd+QRHYAETl57Bsc
	 98PNjk7ua0ezD9K5VCmUWKZtEYtD0r9S6cXd8RB6V2aYwVP70XyGLPIb58bJdoGuFY
	 L2TVjNhIKHqHg==
Message-ID: <sashiko-outbox-285926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/12] scsi: megaraid_sas: validate host_device_list
 count before use as loop bound
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sweeti Vandure" <sweeti.vandure@broadcom.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261223182216.16251-13-sweeti.vandure@broadcom.com>
References: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
 <20261223182216.16251-13-sweeti.vandure@broadcom.com>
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
Date: Wed, 23 Dec 2026 10:34:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: megaraid_sas: invalid-count fallthrough scans stale
  pd_list/ld_ids
- [Medium] megaraid_sas: racy count check and DMA TOCTOU in
  megasas_add_remove_devices()
--

commit 82ef331c5af18aae019331ab8099e46b5cd71fe1
Author: Sweeti Vandure <sweeti.vandure@broadcom.com>

scsi: megaraid_sas: validate host_device_list count before use as loop bound

This commit byte-swaps targetid_list->count and validates it against the
host_device_list_buf capacity before iterating over host_device_list[] in
megasas_add_remove_devices().  It also re-checks targetid_list->count on
each loop iteration and falls through to the PD and VD channel scans when
the count is invalid.

> diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/meg=
araid/megaraid_sas_base.c
> index 246974e8d040d..557d095f4d4e5 100644
> --- a/drivers/scsi/megaraid/megaraid_sas_base.c
> +++ b/drivers/scsi/megaraid/megaraid_sas_base.c

[ ... ]

> @@ -8928,7 +8929,30 @@ void megasas_add_remove_devices(struct megasas_ins=
tance *instance,
> =20
>  	if (instance->enable_fw_dev_list) {
>  		targetid_list =3D instance->host_device_list_buf;
> -		for (i =3D 0; i < targetid_list->count; i++) {
> +
> +		/*
> +		 * count is a firmware-written __le32 field in a DMA-coherent
> +		 * buffer. Used raw as a loop bound it is never byte-swapped
> +		 * and never checked against the buffer's actual capacity, so
> +		 * a firmware-supplied out-of-range value drives the loop
> +		 * below to read past host_device_list[].
> +		 */
> +		count =3D le32_to_cpu(READ_ONCE(targetid_list->count));
> +		if (count > (MEGASAS_MAX_PD + MAX_LOGICAL_DRIVES_EXT)) {
> +			dev_warn_ratelimited(&instance->pdev->dev,
> +					     "Invalid host_device_list count %u; ignoring the device list\n=
",
> +					     count);
> +			count =3D 0;
> +		}

[Severity: Medium]
Can setting count =3D 0 here cause the PD and VD channel scans below to act=
 on
stale pd_list and ld_ids arrays?

The commit message says those scans do not depend on the device list, but
with enable_fw_dev_list set, megasas_update_device_list() only calls
megasas_host_device_list_query() to populate pd_list and ld_ids.  When count
is out of range, it skips updating both arrays yet still returns DCMD_SUCCE=
SS.

On MR_EVT_LD_OFFLINE or MR_EVT_LD_DELETED, megasas_aen_polling() removes the
SCSI device before calling megasas_update_device_list().  Falling through to
SCAN_VD_CHANNEL then sees the stale ld_ids entry and re-adds the removed
logical drive via scsi_add_device().

Returning early on an invalid count avoids scanning stale arrays.

> +
> +		for (i =3D 0; i < count; i++) {
> +			/*
> +			 * The buffer is shared with the device list query and
> +			 * may be refilled while scsi_add_device() sleeps below;
> +			 * never index past the count it currently holds.
> +			 */
> +			if (i >=3D le32_to_cpu(READ_ONCE(targetid_list->count)))
> +				break;
>  			targetid_entry =3D &targetid_list->host_device_list[i];
>  			if (targetid_entry->flags.u.bits.is_sys_pd) {
>  				channel =3D le16_to_cpu(targetid_entry->target_id) /

[Severity: Medium]
Does this per-iteration READ_ONCE() check actually prevent a concurrent
mutation race on host_device_list_buf?

The comment and commit message state that the device list query can refill
host_device_list_buf while scsi_add_device() sleeps.  Outside of probe,
megasas_host_device_list_query() only runs sequentially before this function
on the single embedded instance->hotplug_work item in megasas_aen_polling().

If host_device_list_buf is concurrently modified by asynchronous firmware D=
MA
(or in a stable tree without serialized hotplug work), this check still rac=
es
with __counted_by_le(count) on host_device_list[]:

CPU0                                    Firmware DMA
if (i >=3D le32_to_cpu(READ_ONCE(
    targetid_list->count)))  /* ok */
                                        targetid_list->count =3D 0
&targetid_list->host_device_list[i]
  /* __counted_by_le re-reads count */  <-- UBSAN out-of-bounds

Under CONFIG_UBSAN_BOUNDS, the compiler re-reads targetid_list->count when
evaluating host_device_list[i], so a concurrent write lowering count trigge=
rs
a UBSAN warning (or panic under CONFIG_UBSAN_TRAP).

In addition, reading targetid_list->count without a dma_rmb() allows weakly
ordered CPUs to speculatively load entry fields before observing the updated
count.  Reading is_sys_pd and target_id (twice) directly from coherent DMA
memory without snapshotting the entry can also yield a torn tuple.

Copying the validated entries out of the DMA buffer into local storage (or
scanning the already-populated local arrays) would close these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223182216.1625=
1-1-sweeti.vandure@broadcom.com?part=3D12

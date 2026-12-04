Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401030;
	b=4LPlP7u0Rtyx2SGCpmJ4gmgpZjfneyevM24EEc2R5h4becFQREXrIjmZIfP+vVv3CkEq
	 9sesTbzTuQHwwY8nm32NzLyx3GRMa6hy7RvSsw5qHqqlidXPKYZtkDGRT3PSVvx96zq3R
	 07VxaHdVtSyDioKGEnN/MOcC7hNIPPtJnGhRuSumBVPxc7mM2pqsycL/H9bCQDDf4NC6J
	 tUvKwG/8zBscT0dOjQwaqHuGfKAPin5BmmDkgn7u0rn+fJO97DbgTG4KTD5MIfYN+kZLm
	 GO4svJE8ISDdrCCs5QmAEY4py70zDXRX39Lqqqtg8BF/cIay5HBBgREz8lFErorrBXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401030;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tV8A1eBEYj/9Bhu4pY0T90ANH97wqocv4Bh38byVUHQ=;
	b=QxiHbpwVdlq1xowP5XxFLs6QiFvYprfRLMiDIiePJhk3aOqRVJLDoFpe7WK3hh+/vbo1
	 aSR7OfGn9eEgjldxvSVx0mD8KH0BtCPPbh94joGDsHtYuDh+Nl8JiwJKeNMj3X/GbVHie
	 x+mEaUVqtnKSPDTRPVronfSuZ+D4Sbr73ZfTB58NnIFYs7UjMHOmUyEAAABDB9EJ7b6XX
	 XK1zghjpw5Bv9oYcwHQAYS/hXv0cXQ9/H+UWlafBcfXoy3lXQiYlhCRiAn+mkjHO4Vnph
	 Fz5EsNrYE+nevR9DzBUsNn8IIeFCzYvj3kAZxwDClqgX4awwc2X+ZXmFpSSVjtEoagQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=wLL6Qlmw;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE1F606A322
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 16:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE1F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=wLL6Qlmw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796401027; x=1796660227;
	bh=tV8A1eBEYj/9Bhu4pY0T90ANH97wqocv4Bh38byVUHQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=wLL6QlmwbE4YlYvzVqk/BaIneroTrGBeVBTM/ZW3qSgUat9ZIrMfJwTIxHjaH4fpO
	 Yj7gSM3PWGqyaFvbLYSLbWUpyTXj9sr/q9buOJRl1UfD8Qcrkd47BxjtxHLImuMgbp
	 0OUtgzDvAqSCvyBGH0Yo+MrIIVf2QfshjfxucPhQSfbu8Uc2gtPfu6L+R+58eOAmvm
	 Db5eScWYCGe/IBOWPpD2swxpELEecsRbjghyNvYUUFAlLNZxUMVbzAOHDwNYuxDNa/
	 vE6cy7lOKZg0WGXDqEOEmuAYYGKNzE6hNpHPZjosFLpTLnZotdHoVOmCV3eam/37p2
	 iBQzgd1JZcIhA==
Date: Fri, 04 Dec 2026 16:17:03 +0000
To: "linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>
From: tikipiya0531 <tikipiya0531@proton.me>
Cc: "James.Bottomley@HansenPartnership.com" <James.Bottomley@HansenPartnership.com>, "martin.petersen@oracle.com" <martin.petersen@oracle.com>
Subject: [PATCH] scsi: sd: Validate MODE SENSE lengths in cache_type_store() and sd_read_app_tag_own()
Message-ID: <nTA0JpUV-3_YjaXfC6yAVNnW9-NLW5-dG1WoC8pRITGGORce9irOzQ3bkzRd6VzG5pIsNZ08_ejumoA9o_4rZezvOctyR_WGgk45eZ0kg0A=@proton.me>
Feedback-ID: 221080161:user:proton
X-Pm-Message-ID: a474750f8177cc06638a58d9dce78f18a0e85d39
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The fix for CVE-2026-98232 (commit 3d676e458fe0) added validation of
the device-supplied MODE SENSE length fields in scsi_cdl_enable(), but
two other consumers of the same fields in the sd driver were left
unvalidated.

cache_type_store() computes the MODE SELECT length and the page
pointer from data.length, data.header_length and
data.block_descriptor_length without any check. A device reporting a
total length shorter than its header plus block descriptors makes the
unsigned subtraction wrap, so the read-modify-write of the Caching
page and the subsequent scsi_mode_select() operate past the end of
the 64-byte stack buffer.

sd_read_app_tag_own() indexes the caller-supplied buffer at
header_length + block_descriptor_length (and +5) with only a check
that data.length >=3D 6. A device can push that offset past the end of
the 512-byte revalidate buffer; this runs automatically during
device probe/revalidate.

Validate the header fields in both functions the same way
scsi_cdl_enable() does: walk header_length and
block_descriptor_length against the amount of data actually returned
and bail out if the mode page does not lie entirely within it.

Fixes: 3d676e458fe0 ("scsi: core: Validate MODE SENSE lengths in scsi_cdl_e=
nable()")
Signed-off-by: tikipiya <tikipiya0531@proton.me>
---
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -148,6 +148,7 @@
 =09struct scsi_sense_hdr sshdr;
 =09static const char temp[] =3D "temporary ";
 =09int len, ret;
+=09size_t avail;
=20
 =09if (sdp->type !=3D TYPE_DISK && sdp->type !=3D TYPE_ZBC)
 =09=09/* no cache control on RBC devices; theoretically they
@@ -187,8 +188,25 @@
 =09if (scsi_mode_sense(sdp, 0x08, 8, 0, buffer, sizeof(buffer), SD_TIMEOUT=
,
 =09=09    sdkp->max_retries, &data, NULL))
 =09=09return -EINVAL;
-=09len =3D min_t(size_t, sizeof(buffer), data.length - data.header_length =
-
-=09=09  data.block_descriptor_length);
+
+=09/*
+=09 * The length fields in the mode parameter header are supplied by
+=09 * the device and cannot be trusted. Validate them before use,
+=09 * mirroring scsi_cdl_enable(): the mode page must lie entirely
+=09 * within the data actually returned, and at least the three page
+=09 * bytes accessed below must be present.
+=09 */
+=09avail =3D min_t(size_t, data.length, sizeof(buffer));
+=09if (data.header_length > avail)
+=09=09return -EINVAL;
+=09avail -=3D data.header_length;
+=09if (data.block_descriptor_length > avail)
+=09=09return -EINVAL;
+=09avail -=3D data.block_descriptor_length;
+=09if (avail < 3)
+=09=09return -EINVAL;
+
+=09len =3D avail;
 =09buffer_data =3D buffer + data.header_length +
 =09=09data.block_descriptor_length;
 =09buffer_data[2] &=3D ~0x05;
@@ -3262,6 +3280,7 @@
 static void sd_read_app_tag_own(struct scsi_disk *sdkp, unsigned char *buf=
fer)
 {
 =09int res, offset;
+=09unsigned int avail;
 =09struct scsi_device *sdp =3D sdkp->device;
 =09struct scsi_mode_data data;
 =09struct scsi_sense_hdr sshdr;
@@ -3286,6 +3305,24 @@
 =09=09return;
 =09}
=20
+=09/*
+=09 * The length fields in the mode parameter header are supplied by
+=09 * the device and cannot be trusted. Validate them before using
+=09 * them to index buffer[], mirroring scsi_cdl_enable(): the
+=09 * Control mode page must lie entirely within the data actually
+=09 * returned (at most the 36 bytes requested above), including the
+=09 * page byte read at offset + 5 below.
+=09 */
+=09avail =3D min_t(unsigned int, data.length, 36);
+=09if (data.header_length > avail)
+=09=09goto bad_header;
+=09avail -=3D data.header_length;
+=09if (data.block_descriptor_length > avail)
+=09=09goto bad_header;
+=09avail -=3D data.block_descriptor_length;
+=09if (avail < 6)
+=09=09goto bad_header;
+
 =09offset =3D data.header_length + data.block_descriptor_length;
=20
 =09if ((buffer[offset] & 0x3f) !=3D 0x0a) {
@@ -3299,6 +3336,10 @@
 =09sdkp->ATO =3D 1;
=20
 =09return;
+
+bad_header:
+=09sd_first_printk(KERN_WARNING, sdkp,
+=09=09=09"bogus Control mode page header, assume no ATO\n");
 }
=20
 static unsigned int sd_discard_mode(struct scsi_disk *sdkp)

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196839;
	b=lh9LIFhK0otPxV2UBnbiuflRjVpXgwaPA7cIeXnq+K8iqpUeY5rjVHe9a2zg2p2ir21n
	 /QgHZXS3Iw0vRg/nLLLJviVqA+8aSCFymjApBnAQMls4F33ILvR3brfydv/bJDnzpmON6
	 tV2O88RbM/2rNyK/6V1q+QWtKvRTjlHZ7OBvxdHsrtIna5i8EpgH7J9cX6ZkX4hj2z0YB
	 l+rMIiuGpT6VEZeFq2e8vYIQu5R9FNcPwBHdLeNrbJfqbPZWYJ6ei6qGLO6jSCRsGwtU5
	 qlq2RCW3GbTpuC7Ve4P9DWvcdAaVo5GNUAT65IKcdnZTo22MOlEeDCmInkphoErX/EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196839;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=TPv5DwmT7v9StSCWO8/sragHOt8EIFJafFS08D8l8GA=;
	b=gl1Y7G+4qB4h0G2LLGpxTZdt87tYblWra4cdBZxZkBtiQmE76VQMAkLyOZkngNFoiwm2
	 eswekv0SoqYDDLi2f9PEkFVagVegsMTVFyxZVU853MK5AfETrKOfBpgAAKnNkWyWpyWVh
	 XsoxsudDT638X9HlXLQ0K1LzL+biNiLwovdmPewR7E2/SVpd8Z7IoIHskwf6KFWNFbBhs
	 a3blyQLYKSbZxNPQ5Td1kOG3vC1kr6oyXCC0fzAwFvtG3qfDkDCmJKDZVtU2tjAqiViO0
	 5FOdZPUo2m7Hxmdd6vuIW++DgQlulUiJ+gmN+tRRBTlLex+LTO7Nvq/qxEkjvdsFEpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LUrVWdpu;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289CB606A31F
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 11:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 289CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LUrVWdpu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=TP
	v5DwmT7v9StSCWO8/sragHOt8EIFJafFS08D8l8GA=; b=LUrVWdpuZUsYAy5mFJ
	7vfCirvifTmEcKw1Gel66Zmx6dcj4hr2yOUOLled51n+wFSGxv/R1MONYEX9PhiG
	cyJhHmO7b9iTG6QAN14eXxfUW0/RTMkcTdk9B7C0q5PUBB9yRUE40cqqzgV+Akjr
	emNHd+rffvgX+DyzkAWTXIf9o=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3f7EzTi5rS8OpQg--.11118S2;
	Fri, 25 Dec 2026 19:06:28 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: James.Bottomley@HansenPartnership.com
Cc: mkp@kernel.org,
	bvanassche@acm.org,
	dlemoal@kernel.org,
	linux-scsi@vger.kernel.org,
	Shawn Shao <shawnq1@163.com>
Subject: [PATCH] scsi: csiostor: validate VPD keyword lengths
Date: Fri, 25 Dec 2026 11:06:27 +0000
Message-Id: <20261225110627.158369-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3f7EzTi5rS8OpQg--.11118S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuryxCr4xKr18WF4kXF17trb_yoW5WryDpF
	90k343Zw4Uta9xWw1Skr4fAFnYyas7Ar4xKayfW3WrZ3Z3KFWjgFykJFyY9F18Wrs5Zr1U
	Zrn5Ja1fu3yUJaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRW7K7UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RQHFWsuTjSxhwAA3+

The csiostor VPD-R parser trusts keyword lengths while walking a fixed
1024-byte EEPROM buffer. A zero-length RV keyword at the end of the buffer
returns a value offset equal to VPD_LEN, and the checksum loop reads one byte
past the allocation before rejecting the data.

Check each keyword payload against the declared VPD-R end. Require RV to
contain its checksum byte and EC to contain the bytes copied by the driver,
so malformed EEPROM contents are rejected before checksum and copy access.

Fixes: a3667aaed569 ("[SCSI] csiostor: Chelsio FCoE offload driver")

---
Tested: The deterministic ASan/UBSan model reproduces a one-byte heap read past the 1024-byte baseline buffer for a zero-length RV keyword at the buffer end. Patched malformed cases are rejected; valid one-byte RV and RV with reserved trailing bytes pass.
Reproduction material: https://gist.github.com/shaos26/a9502b9acf372aacecf31c32d21c516d

drivers/scsi/csiostor/csio_hw.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/csiostor/csio_hw.c b/drivers/scsi/csiostor/csio_hw.c
index b5a36615a22b..949ac73d8a18 100644
--- a/drivers/scsi/csiostor/csio_hw.c
+++ b/drivers/scsi/csiostor/csio_hw.c
@@ -261,23 +261,28 @@ struct t4_vpd_hdr {
 static int
 csio_hw_get_vpd_keyword_val(const struct t4_vpd_hdr *v, const char *kw)
 {
-	int32_t i;
-	int32_t offset , len;
+	s32 i;
+	s32 offset, len, end;
 	const uint8_t *buf = &v->id_tag;
 	const uint8_t *vpdr_len = &v->vpdr_tag;
+
 	offset = sizeof(struct t4_vpd_hdr);
-	len =  (uint16_t)vpdr_len[1] + ((uint16_t)vpdr_len[2] << 8);
+	len = (uint16_t)vpdr_len[1] + ((uint16_t)vpdr_len[2] << 8);
 
 	if (len + sizeof(struct t4_vpd_hdr) > VPD_LEN)
 		return -EINVAL;
+	end = offset + len;
+
+	for (i = offset; i + VPD_INFO_FLD_HDR_SIZE <= end;) {
+		if (buf[i + 2] > end - i - VPD_INFO_FLD_HDR_SIZE)
+			return -EINVAL;
 
-	for (i = offset; (i + VPD_INFO_FLD_HDR_SIZE) <= (offset + len);) {
-		if (memcmp(buf + i , kw, 2) == 0) {
+		if (memcmp(buf + i, kw, 2) == 0) {
 			i += VPD_INFO_FLD_HDR_SIZE;
 			return i;
 		}
 
-		i += VPD_INFO_FLD_HDR_SIZE + buf[i+2];
+		i += VPD_INFO_FLD_HDR_SIZE + buf[i + 2];
 	}
 
 	return -EINVAL;
@@ -351,6 +356,12 @@ csio_hw_get_vpd_params(struct csio_hw *hw, struct csio_vpd *p)
 } while (0)
 
 	FIND_VPD_KW(i, "RV");
+	if (!vpd[i - 1]) {
+		csio_err(hw, "invalid VPD RV keyword length %u\n",
+			 (unsigned int)vpd[i - 1]);
+		kfree(vpd);
+		return -EINVAL;
+	}
 	for (csum = 0; i >= 0; i--)
 		csum += vpd[i];
 
@@ -360,6 +371,11 @@ csio_hw_get_vpd_params(struct csio_hw *hw, struct csio_vpd *p)
 		return -EINVAL;
 	}
 	FIND_VPD_KW(ec, "EC");
+	if (vpd[ec - 1] < EC_LEN) {
+		csio_err(hw, "invalid VPD EC keyword length\n");
+		kfree(vpd);
+		return -EINVAL;
+	}
 	FIND_VPD_KW(sn, "SN");
 #undef FIND_VPD_KW
 


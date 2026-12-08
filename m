Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710379;
	b=SnQcTTcI+3FyEUo3BgRyqLUsrdGkE+S6CYceP2WtkLf69Twg5VT2HlRlbWwvD8Bu2NTS
	 U1wFLVtaL3HO3ssy34IAkeaKWdSAfzjyRMqCmiW2gvu9sy43zoorREKH6gncf3aHvdZ9X
	 xoh7uedPxnFDjF4fqEDP8qTGz4VYC4R5vrqpTdW6k/VO1MMwskBIhLLMkJaVSM+gtWZs4
	 h10OfMSDGJY6qi1IEM2Y/Q1bVjo1H60+N4rmTDYOEgjpaUjBWi+PAuMag3vzp6W4zm8JB
	 DDZF9bSucAxNZQ56jCDuOr5wdIM1Oo8U8GZ1WQqEOsNnF3ccKyKLN0u7AoJGQq7aHSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710379;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8qfCOlFGY2JYc/ReuFiOUB/GM3a7nvykI/TpXb5tIZQ=;
	b=khi0S5gsFsVgvntFzaYHazPFeM9si9YU0lAD/uXdewRqleY6wXPKnMhNZRbz8iP2g/k2
	 eSMahr0VQrN5Woe2si4WDSUNuZG33XlnOuK3dlZotzJVRLCkPVmZEANQ1+2dGNCMBdgbq
	 xBjSBGjZgwrdRf42+s8aIlNpwvTTyc76JE0rQyQiG6FWpqtEpkyED2aY93mtIQSR3Kovm
	 hcVIIN7OJ0+WioqGVos1DbTishkdJ4ECDKqmaL4V4w5okJ3vxVdx9if9eKupAVoxFm48W
	 dbutz8kpg8FWN9Azr4DkrKOarShWID5E9JQrlEIeFr8PvtyM3rRdm05oJ+qSqjW5gYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=SayZBZn8;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC716606A31D;
	Tue,  8 Dec 2026 06:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC716606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=SayZBZn8
Received: by linux.microsoft.com (Postfix, from userid 1134)
	id 61B0420B717A; Mon,  7 Dec 2026 22:12:56 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 61B0420B717A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796710376;
	bh=8qfCOlFGY2JYc/ReuFiOUB/GM3a7nvykI/TpXb5tIZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SayZBZn8wkfxxo2EbHxWhM8HuI52cdT0wSPc/putwflYhpN93TT3NdqsEPqibpJUP
	 7R3ayYyNYBBOWrDvRIPG+J8cRvdLbiRdGPGX4XWz7YEd66NPGDvkNWUjCbFeZtQuxw
	 xOzLzsdr2b0S/U+QNvzblmx295fWexiy2PMlDQ4c=
From: Shradha Gupta <shradhagupta@linux.microsoft.com>
To: "K . Y . Srinivasan" <kys@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Long Li <longli@microsoft.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <martin.petersen@oracle.com>
Cc: Shradha Gupta <shradhagupta@linux.microsoft.com>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	stable@vger.kernel.org,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Subject: [PATCH 2/2] Drivers: hv: vmbus: Reject oversized packets and cap storvsc transfers
Date: Mon,  7 Dec 2026 22:12:51 -0800
Message-ID: <20261208061254.755309-1-shradhagupta@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208061221.755016-1-shradhagupta@linux.microsoft.com>
References: <20261208061221.755016-1-shradhagupta@linux.microsoft.com>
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

A VMBus packet descriptor stores the packet length in 8-byte units in a
16-bit field, limiting a packet to 524280 bytes.
vmbus_sendpacket_getid() and vmbus_sendpacket_mpb_desc() check neither
the u32 length calculation nor this limit, so an oversized packet is
written to the ring with a truncated length.

storvsc can build such packets. Since commit 1d3e0980782f ("scsi:
storvsc: Correct reporting of Hyper-V I/O size limits"), max_sectors
follows the host's max_transfer_bytes, and each request carries one PFN
per Hyper-V page in a single packet. A host limit of about 256 MiB or
more therefore allows packets that do not fit. The derived sg_tablesize,
unchecked since commit be0cf6ca301c ("scsi: storvsc: Set the tablesize
based on the information given by the host"), can also overflow its
16-bit field.

Add VMBUS_MAX_PACKET_LEN and return -EINVAL from both send functions
when the packet length overflows or exceeds it. Cap max_xfer_bytes in
storvsc_probe() so that a request, including one extra PFN for a buffer
that does not start on a page boundary, always fits in a packet. This
also keeps sg_tablesize in range.

Both changes are in one patch because storvsc does not complete a
request whose send fails with -EINVAL; the VMBus check alone would leave
such a request hanging.

The cap is about 256 MiB, far above what current hosts advertise.

Fixes: be0cf6ca301c ("scsi: storvsc: Set the tablesize based on the information given by the host")
Fixes: 1d3e0980782f ("scsi: storvsc: Correct reporting of Hyper-V I/O size limits")
Cc: stable@vger.kernel.org
Reviewed-by: Naman Jain <namjain@linux.microsoft.com>
Co-developed-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Signed-off-by: Shradha Gupta <shradhagupta@linux.microsoft.com>
---
 drivers/hv/channel.c       | 28 ++++++++++++++++++++++++----
 drivers/scsi/storvsc_drv.c | 13 +++++++++++++
 include/linux/hyperv.h     |  6 ++++++
 3 files changed, 43 insertions(+), 4 deletions(-)

diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
index 6821f225248b..762e2a07342b 100644
--- a/drivers/hv/channel.c
+++ b/drivers/hv/channel.c
@@ -19,6 +19,7 @@
 #include <linux/interrupt.h>
 #include <linux/set_memory.h>
 #include <linux/export.h>
+#include <linux/overflow.h>
 #include <asm/page.h>
 #include <asm/mshyperv.h>
 
@@ -1026,6 +1027,18 @@ void vmbus_close(struct vmbus_channel *channel)
 }
 EXPORT_SYMBOL_GPL(vmbus_close);
 
+static int vmbus_calc_packetlen(u32 hdr_len, u32 data_len, u32 *packetlen,
+				u32 *packetlen_aligned)
+{
+	if (check_add_overflow(hdr_len, data_len, packetlen) ||
+	    *packetlen > VMBUS_MAX_PACKET_LEN)
+		return -EINVAL;
+
+	/* The limit is 8-byte aligned, so rounding up stays within it. */
+	*packetlen_aligned = ALIGN(*packetlen, sizeof(u64));
+	return 0;
+}
+
 /**
  * vmbus_sendpacket_getid() - Send the specified buffer on the given channel
  * @channel: Pointer to vmbus_channel structure
@@ -1048,12 +1061,16 @@ int vmbus_sendpacket_getid(struct vmbus_channel *channel, void *buffer,
 			   enum vmbus_packet_type type, u32 flags)
 {
 	struct vmpacket_descriptor desc;
-	u32 packetlen = sizeof(struct vmpacket_descriptor) + bufferlen;
-	u32 packetlen_aligned = ALIGN(packetlen, sizeof(u64));
+	u32 packetlen, packetlen_aligned;
 	struct kvec bufferlist[3];
 	u64 aligned_data = 0;
 	int num_vecs = ((bufferlen != 0) ? 3 : 1);
+	int ret;
 
+	ret = vmbus_calc_packetlen(sizeof(desc), bufferlen, &packetlen,
+				   &packetlen_aligned);
+	if (ret)
+		return ret;
 
 	/* Setup the descriptor */
 	desc.type = type; /* VmbusPacketTypeDataInBand; */
@@ -1113,9 +1130,12 @@ int vmbus_sendpacket_mpb_desc(struct vmbus_channel *channel,
 	u32 packetlen_aligned;
 	struct kvec bufferlist[3];
 	u64 aligned_data = 0;
+	int ret;
 
-	packetlen = desc_size + bufferlen;
-	packetlen_aligned = ALIGN(packetlen, sizeof(u64));
+	ret = vmbus_calc_packetlen(desc_size, bufferlen, &packetlen,
+				   &packetlen_aligned);
+	if (ret)
+		return ret;
 
 	/* Setup the descriptor */
 	desc->type = VM_PKT_DATA_USING_GPA_DIRECT;
diff --git a/drivers/scsi/storvsc_drv.c b/drivers/scsi/storvsc_drv.c
index 58b6ae96d03f..3ee526788f7a 100644
--- a/drivers/scsi/storvsc_drv.c
+++ b/drivers/scsi/storvsc_drv.c
@@ -390,6 +390,18 @@ static void storvsc_on_channel_callback(void *context);
 #define STORVSC_MAX_PKT_SIZE (sizeof(struct vmpacket_descriptor) +\
 			      sizeof(struct vstor_packet))
 
+/*
+ * Each I/O request is sent as a single VMBus packet that holds the PFN
+ * array and a vstor_packet. Bound the transfer size so that the length
+ * of that packet does not exceed VMBUS_MAX_PACKET_LEN, allowing one
+ * extra PFN for a buffer that does not start on a page boundary.
+ */
+#define STORVSC_MAX_PFN_COUNT ((VMBUS_MAX_PACKET_LEN -			\
+				sizeof(struct vmbus_packet_mpb_array) -	\
+				sizeof(struct vstor_packet)) / sizeof(u64))
+#define STORVSC_MAX_XFER_SIZE ((u32)((STORVSC_MAX_PFN_COUNT - 1) *	\
+				     HV_HYP_PAGE_SIZE))
+
 struct storvsc_cmd_request {
 	struct scsi_cmnd *cmd;
 
@@ -2063,6 +2075,7 @@ static int storvsc_probe(struct hv_device *device,
 	 * protecting it from any weird value.
 	 */
 	max_xfer_bytes = round_down(stor_device->max_transfer_bytes, HV_HYP_PAGE_SIZE);
+	max_xfer_bytes = min(max_xfer_bytes, STORVSC_MAX_XFER_SIZE);
 	if (is_fc)
 		max_xfer_bytes = min(max_xfer_bytes, STORVSC_FC_MAX_XFER_SIZE);
 
diff --git a/include/linux/hyperv.h b/include/linux/hyperv.h
index a2b484679eb4..714f43c36703 100644
--- a/include/linux/hyperv.h
+++ b/include/linux/hyperv.h
@@ -362,6 +362,12 @@ struct vmpacket_descriptor {
 	u64 trans_id;
 } __packed;
 
+/*
+ * len8 holds the total packet length in 8-byte units, which bounds the
+ * size of a packet that can be sent on a VMBus channel.
+ */
+#define VMBUS_MAX_PACKET_LEN	((u32)U16_MAX << 3)
+
 struct vmpacket_header {
 	u32 prev_pkt_start_offset;
 	struct vmpacket_descriptor descriptor;
-- 
2.43.0


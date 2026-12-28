Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798434225;
	b=QdVwdkdqQwYI/8TWF1DrmQV3YKBOPtkzE68HRQJ67ZyoFk2KdqkUFs0OwSuB6INrh2zm
	 OY/07aoKIGOHWweJoCzqM4pLw/gA9llPQSh1Gff+ciW6fTznihm8GLlbfA/bv1bmAA4dQ
	 f0eBpDmmcOB2TVWLYiv1w1Tw1R62GCoGw506mQMkwFTATHlD455VSlZstUpdO2kn3UgV6
	 5t1dq+0y4n7fV3xXu6Ei2K+0Nm6oOD38pYIWgdfz/CtP5MQqQSDpW/K7SLz3aYQgMNGl7
	 ecWWy3MzgV4rwc8MMxoUEHMoKk7DA8Z1D22+l+/5i/BYbSyaR9hLSckigDgs8bQja2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798434225;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JykshLeqX58E05wF4ozxFBB1GrjOTSYlqD1/bo7aDyQ=;
	b=lgS21I3nrV6eJRpg8AD0boj5RaJUWtWnkoULcMyLskIPVnl6HMEx6pKWKROO3e2f6Q2s
	 ZKXsyM4QTcMGIUuCoOtFHS5PDzdqFHQ48/l3WPO/KD/xne/p9BQxeNtnYBZnyS8+GB0LA
	 9yt4kwJXOjTuTK5LIbCNwzBWV9wuHA8iOwOQWMiGTB7M3JcOhGc1hJ1cDbw0Jq1sk5ZfO
	 2wn+/o7/0p/QQhXo20C9qRKfsAArAHToA5f53P5yzQUcjCCZvJ0Pn3WAsdQbEeba5FL5/
	 jH1tzqDKrlqZKmMrCZzzcaVVDFKulnR5Qz4r6H8T4VqA8pg+9iM4kV2u5J3zUdz+SAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Ru0fWuao;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4ABA4606A31F;
	Mon, 28 Dec 2026 05:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Ru0fWuao
Received: by linux.microsoft.com (Postfix, from userid 1134)
	id A6EE320B7166; Sun, 27 Dec 2026 21:03:41 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com A6EE320B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798434221;
	bh=JykshLeqX58E05wF4ozxFBB1GrjOTSYlqD1/bo7aDyQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Ru0fWuaoX5piW2YSHB9GUANNX06UV5ttf7BDc9m01OUpXsMAu2yakIi86K2Oskn4r
	 yVpHenphtbTe7a26nkFpY98T769vgbj1HGvrE4N84gDsE/IBqKyK8eCUiztl/c3SbV
	 NR52azdcj9+qGD73vJbwyrpB3kOMuaFb3B1Dq7hY=
From: Shradha Gupta <shradhagupta@linux.microsoft.com>
To: Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Shradha Gupta <shradhagupta@linux.microsoft.com>,
	Shradha Gupta <shradhagupta@microsoft.com>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Subject: [PATCH v2 2/2] Drivers: hv: vmbus: Reject oversized packets and cap storvsc transfers
Date: Sun, 27 Dec 2026 21:03:34 -0800
Message-ID: <20261228050340.1018278-1-shradhagupta@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261228050307.1016431-1-shradhagupta@linux.microsoft.com>
References: <20261228050307.1016431-1-shradhagupta@linux.microsoft.com>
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

The VMBus descriptor encodes packet length in a 16-bit field in units
of eight bytes. Check the header and data length sum before rounding
and encoding it, so neither arithmetic overflow nor truncation can
produce a descriptor with the wrong length.

Each storvsc data request carries one PFN per Hyper-V page. Cap the
transfer size reported to SCSI so the packet length fits in the
16-bit field, allowing an extra PFN for an unaligned buffer. The usual
4 MiB block-layer limit is well below this bound, but max_sectors_kb
can be raised up to the hardware limit. Checking the default at build
time would not bound that runtime limit.

This is preventive hardening; no oversized request has been observed
under normal queue settings.

At probe, reject a host maximum below PAGE_SIZE before requesting
subchannels. The block layer requires a queue to support at least one
guest page. Rounding a limit smaller than one Hyper-V page down to
zero would cause SCSI to treat it as unspecified. Keep rounding in
Hyper-V page units.

Apply this check only at probe, where storvsc sets the queue limits.
Resume queries the host again but retains the existing queue limits.
Leave reconnect behavior unchanged.

If VMBus rejects the packet length with -EINVAL before sending, no
completion will arrive from the host. Unmap the command, free any
allocated descriptor and complete the command locally with an error
and a full residual. Keep the existing requeue behavior for -EAGAIN.

Co-developed-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Signed-off-by: Shradha Gupta <shradhagupta@linux.microsoft.com>
---
 drivers/hv/channel.c       | 28 +++++++++++++++++---
 drivers/scsi/storvsc_drv.c | 52 ++++++++++++++++++++++++++++----------
 include/linux/hyperv.h     |  6 +++++
 3 files changed, 68 insertions(+), 18 deletions(-)

diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
index a0883ddf32e2..d47cfbfa3069 100644
--- a/drivers/hv/channel.c
+++ b/drivers/hv/channel.c
@@ -21,6 +21,7 @@
 #include <linux/set_memory.h>
 #include <linux/vmalloc.h>
 #include <linux/export.h>
+#include <linux/overflow.h>
 #include <asm/page.h>
 #include <asm/mshyperv.h>
 
@@ -1203,6 +1204,18 @@ void vmbus_close(struct vmbus_channel *channel)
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
@@ -1225,12 +1238,16 @@ int vmbus_sendpacket_getid(struct vmbus_channel *channel, void *buffer,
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
@@ -1290,9 +1307,12 @@ int vmbus_sendpacket_mpb_desc(struct vmbus_channel *channel,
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
index 625db97d1a03..3934fd82da9a 100644
--- a/drivers/scsi/storvsc_drv.c
+++ b/drivers/scsi/storvsc_drv.c
@@ -395,6 +395,18 @@ static void storvsc_on_channel_callback(void *context);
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
 
@@ -882,7 +894,8 @@ static int storvsc_execute_vstor_op(struct hv_device *device,
 	return ret;
 }
 
-static int storvsc_channel_init(struct hv_device *device, bool is_fc)
+static int storvsc_channel_init(struct hv_device *device, bool is_fc,
+				bool is_resume)
 {
 	struct storvsc_device *stor_device;
 	struct storvsc_cmd_request *request;
@@ -949,6 +962,15 @@ static int storvsc_channel_init(struct hv_device *device, bool is_fc)
 	if (ret != 0)
 		return ret;
 
+	stor_device->max_transfer_bytes =
+		vstor_packet->storage_channel_properties.max_transfer_bytes;
+	/* Only probe derives the SCSI queue limits from this value. */
+	if (!is_resume && stor_device->max_transfer_bytes < PAGE_SIZE) {
+		dev_err(&device->device, "Unsupported maximum transfer size: %u bytes\n",
+			stor_device->max_transfer_bytes);
+		return -EINVAL;
+	}
+
 	/*
 	 * Check to see if multi-channel support is there.
 	 * Hosts that implement protocol version of 5.1 and above
@@ -979,9 +1001,6 @@ static int storvsc_channel_init(struct hv_device *device, bool is_fc)
 	    STORAGE_CHANNEL_SUPPORTS_MULTI_CHANNEL)
 		process_sub_channels = true;
 
-	stor_device->max_transfer_bytes =
-		vstor_packet->storage_channel_properties.max_transfer_bytes;
-
 	if (!is_fc)
 		goto done;
 
@@ -1378,7 +1397,7 @@ static void storvsc_on_channel_callback(void *context)
 }
 
 static int storvsc_connect_to_vsp(struct hv_device *device, u32 ring_size,
-				  bool is_fc)
+				  bool is_fc, bool is_resume)
 {
 	struct vmstorage_channel_properties props;
 	int ret;
@@ -1398,7 +1417,7 @@ static int storvsc_connect_to_vsp(struct hv_device *device, u32 ring_size,
 	if (ret != 0)
 		return ret;
 
-	ret = storvsc_channel_init(device, is_fc);
+	ret = storvsc_channel_init(device, is_fc, is_resume);
 	if (ret)
 		vmbus_close(device->channel);
 
@@ -1879,12 +1898,20 @@ static enum scsi_qc_status storvsc_queuecommand(struct Scsi_Host *host,
 		goto err_free_payload;
 	}
 
-	return 0;
+	if (ret != -EINVAL)
+		return 0;
 
 err_free_payload:
 	if (payload_sz > sizeof(cmd_request->mpb))
 		kfree(payload);
 
+	if (ret == -EINVAL) {
+		set_host_byte(scmnd, DID_ABORT);
+		scsi_set_resid(scmnd, length);
+		scsi_done(scmnd);
+		return 0;
+	}
+
 	return ret;
 }
 
@@ -1996,7 +2023,8 @@ static int storvsc_probe(struct hv_device *device,
 	dma_set_min_align_mask(&device->device, HV_HYP_PAGE_SIZE - 1);
 
 	stor_device->port_number = host->host_no;
-	ret = storvsc_connect_to_vsp(device, aligned_ringbuffer_size, is_fc);
+	ret = storvsc_connect_to_vsp(device, aligned_ringbuffer_size, is_fc,
+				     false);
 	if (ret)
 		goto err_out1;
 
@@ -2027,12 +2055,8 @@ static int storvsc_probe(struct hv_device *device,
 	}
 	/* max cmd length */
 	host->max_cmd_len = STORVSC_MAX_CMD_LEN;
-	/*
-	 * Any reasonable Hyper-V configuration should provide
-	 * max_transfer_bytes value aligning to HV_HYP_PAGE_SIZE,
-	 * protecting it from any weird value.
-	 */
 	max_xfer_bytes = round_down(stor_device->max_transfer_bytes, HV_HYP_PAGE_SIZE);
+	max_xfer_bytes = min(max_xfer_bytes, STORVSC_MAX_XFER_SIZE);
 	if (is_fc)
 		max_xfer_bytes = min(max_xfer_bytes, STORVSC_FC_MAX_XFER_SIZE);
 
@@ -2188,7 +2212,7 @@ static int storvsc_resume(struct hv_device *hv_dev)
 	int ret;
 
 	ret = storvsc_connect_to_vsp(hv_dev, aligned_ringbuffer_size,
-				     hv_dev_is_fc(hv_dev));
+				     hv_dev_is_fc(hv_dev), true);
 	return ret;
 }
 
diff --git a/include/linux/hyperv.h b/include/linux/hyperv.h
index e85a1a043eac..28a109c19966 100644
--- a/include/linux/hyperv.h
+++ b/include/linux/hyperv.h
@@ -394,6 +394,12 @@ struct vmpacket_descriptor {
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400068;
	b=a7Po8jMj6a7L7urBWpkhm5JKTS6E37PzrMYl2fn1ncK359mT2odI363bgscBtr3/zj1M
	 AhVGM8KxkAnPCY3F1ACLn8TFv/1F1dEqkdG8Ts27td2ibRGREFd7rRHcioL3WzexR9cs0
	 dWj0eUuJbJQ4O544IUHX49rFetZCF5gnLr8V9+3+H+13xnM9l6ztvgUkWO+2qmzS1QQ3H
	 3wUORAz6dieJ/+IqDLhLX2lAJdWqzdzHYan5E+zQtYbDetg8k/amrSlxu0trLriuWPET8
	 V6TpwFFSyfnmg0Scrlglq6BVi36knSF5kPTGch3f9iyXAzkWR75aj+DcTJPBIrsfdng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400068;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=fvY9RIHi3zhwgsDRPRX6YnI8QvHh8F5+sNRWroA/HD4=;
	b=C2c0t9Ze0zoIFAdInwV7OkgKHXa6MhQgBU9J2VMAiAvKqavMXxXveTxE9DDtpqfPJU/l
	 t+LoWalgxGgbRoeurQhB5GYP1MwDk3bZ7Q3INc2uTqaWpSlgApbwiuc4xwwbjwFvpJMWM
	 sVO6RyW0XKqrTGvXkaKjwrezLUIkPXx7DIeJiWEr0XGUtM/VWz2/9iu3j+oz8osFQsw/T
	 SAmuV1WebcGBNnkmVCVqpOjEvbLL78Pa/Vct2FJb/SCUAq6YejCPV6Zpi9ki6C3dBUMow
	 9wdB7Wc7Qyc9i/KDv+VBL3Zj8xjdvndUgE2usb/EymPnp+LaIA4wh2Lus1NcZlU0X5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bUWmCY1Q;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 025A0606A31D;
	Wed, 16 Dec 2026 05:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 025A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bUWmCY1Q
Received: by linux.microsoft.com (Postfix, from userid 1134)
	id 8880720B716D; Tue, 15 Dec 2026 21:47:47 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 8880720B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797400067;
	bh=fvY9RIHi3zhwgsDRPRX6YnI8QvHh8F5+sNRWroA/HD4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bUWmCY1Q/Bisd5l08Ys59hxpXnbjb1Oeq5/UbIaRZuxB5sM1PH6wA9qba4PrnzXW1
	 7hWlMRGtcqCGZnl15sy3qsnN25eZxPB1IbhFIP5M9zDgnw6vrn3zw759o4sdHLgg8b
	 8TNUT7cu2UylOTWW0A9FPL2xvhraOjf83E4+OX0c=
Date: Tue, 15 Dec 2026 21:47:47 -0800
From: Shradha Gupta <shradhagupta@linux.microsoft.com>
To: Michael Kelley <mhklinux@outlook.com>
Cc: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	"Martin K. Petersen" <martin.petersen@oracle.com>,
	"linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Subject: Re: [PATCH 2/2] Drivers: hv: vmbus: Reject oversized packets and cap
 storvsc transfers
Message-ID: <ayImA5v6wigpvXcK@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261208061221.755016-1-shradhagupta@linux.microsoft.com>
 <20261208061254.755309-1-shradhagupta@linux.microsoft.com>
 <MN2PR02MB6863B3F4176D71F691D0EC6BD4542@MN2PR02MB6863.namprd02.prod.outlook.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <MN2PR02MB6863B3F4176D71F691D0EC6BD4542@MN2PR02MB6863.namprd02.prod.outlook.com>

On Thu, Dec 10, 2026 at 08:06:39PM +0000, Michael Kelley wrote:
> From: Shradha Gupta <shradhagupta@linux.microsoft.com> Sent: Monday, December 7, 2026 10:13 PM
> > 
> > A VMBus packet descriptor stores the packet length in 8-byte units in a
> > 16-bit field, limiting a packet to 524280 bytes.
> > vmbus_sendpacket_getid() and vmbus_sendpacket_mpb_desc() check neither
> > the u32 length calculation nor this limit, so an oversized packet is
> > written to the ring with a truncated length.
> 
> Same discussion from Patch 1 of the series applies to the above
> paragraph.
> 
> > 
> > storvsc can build such packets. Since commit 1d3e0980782f ("scsi:
> > storvsc: Correct reporting of Hyper-V I/O size limits"), max_sectors
> > follows the host's max_transfer_bytes, and each request carries one PFN
> > per Hyper-V page in a single packet. A host limit of about 256 MiB or
> > more therefore allows packets that do not fit. The derived sg_tablesize,
> > unchecked since commit be0cf6ca301c ("scsi: storvsc: Set the tablesize
> > based on the information given by the host"), can also overflow its
> > 16-bit field.
> 
> I don't think this justification works. Even if a malicious Hyper-V host
> were to return a very large and bogus max_transfer_bytes, the Linux
> block subsystem limits the max size of a single I/O to 4 MiB
> (BLK_DEF_MAX_SECTORS_CAP). storvsc will never receive an I/O request
> exceeding this limit. The difference can be seen in /sys/block/sda/queue
> where max_hw_sectors_kb shows 8192 for a Hyper-V SCSI device,
> reflecting Hyper-V reporting max_transfer_bytes as 8 MiB. But
> /sys/block/sda/queue/max_sectors_kb is 4096, reflecting the
> value of BLK_DEF_MAX_SECTORS_CAP. The latter is what
> controls the max I/O request size. It *is* possible for a root
> user to write to /sys/block/sda/queue/max_sectors_kb to make
> the limit larger, but capped at max_hw_sectors_kb (which is
> read-only). But if someone makes such a change, they take
> the risk that something breaks.
> 
> There's a similar limit on sg_tablesize (SG_MAX_SEGMENTS, which
> is 2048).
> 
> If you really want to add a check, maybe it would be sufficient to do
> a compile-time assert that BLK_DEF_MAX_SECTORS_CAP is less than
> STORVSC_MAX_XFER_SIZE?
> 
> And again, backporting seems like unnecessary overhead for
> the people who do the backports.
> 
> Michael
>
Hi Michael,

Thanks for pointing this out. I agree that the 4 MiB default I/O size
limit is well below what storvsc can describe in one packet. A large
host-advertised maximum alone doesn’t mean storvsc will see an oversized
request. This is preventive hardening, we haven’t observed such a
failure.

I considered the compile-time assertion. It would catch a block-layer
default that exceeds storvsc’s limit, but it wouldn’t cover a runtime
increase to max_sectors_kb or check packets from other VMBus drivers.
I’d prefer to cap the transfer size storvsc advertises to the block
layer and check the actual packet length in VMBus before encoding it.

I can clarify the rationale in v2 and update storvsc to complete the
command with an error if VMBus rejects the packet length before sending
it.

Thanks,
Shradha 
> > 
> > Add VMBUS_MAX_PACKET_LEN and return -EINVAL from both send functions
> > when the packet length overflows or exceeds it. Cap max_xfer_bytes in
> > storvsc_probe() so that a request, including one extra PFN for a buffer
> > that does not start on a page boundary, always fits in a packet. This
> > also keeps sg_tablesize in range.
> > 
> > Both changes are in one patch because storvsc does not complete a
> > request whose send fails with -EINVAL; the VMBus check alone would leave
> > such a request hanging.
> > 
> > The cap is about 256 MiB, far above what current hosts advertise.
> > 
> > Fixes: be0cf6ca301c ("scsi: storvsc: Set the tablesize based on the information given by the host")
> > Fixes: 1d3e0980782f ("scsi: storvsc: Correct reporting of Hyper-V I/O size limits")
> > Cc: stable@vger.kernel.org
> > Reviewed-by: Naman Jain <namjain@linux.microsoft.com>
> > Co-developed-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
> > Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
> > Signed-off-by: Shradha Gupta <shradhagupta@linux.microsoft.com>
> > ---
> >  drivers/hv/channel.c       | 28 ++++++++++++++++++++++++----
> >  drivers/scsi/storvsc_drv.c | 13 +++++++++++++
> >  include/linux/hyperv.h     |  6 ++++++
> >  3 files changed, 43 insertions(+), 4 deletions(-)
> > 
> > diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
> > index 6821f225248b..762e2a07342b 100644
> > --- a/drivers/hv/channel.c
> > +++ b/drivers/hv/channel.c
> > @@ -19,6 +19,7 @@
> >  #include <linux/interrupt.h>
> >  #include <linux/set_memory.h>
> >  #include <linux/export.h>
> > +#include <linux/overflow.h>
> >  #include <asm/page.h>
> >  #include <asm/mshyperv.h>
> > 
> > @@ -1026,6 +1027,18 @@ void vmbus_close(struct vmbus_channel *channel)
> >  }
> >  EXPORT_SYMBOL_GPL(vmbus_close);
> > 
> > +static int vmbus_calc_packetlen(u32 hdr_len, u32 data_len, u32 *packetlen,
> > +				u32 *packetlen_aligned)
> > +{
> > +	if (check_add_overflow(hdr_len, data_len, packetlen) ||
> > +	    *packetlen > VMBUS_MAX_PACKET_LEN)
> > +		return -EINVAL;
> > +
> > +	/* The limit is 8-byte aligned, so rounding up stays within it. */
> > +	*packetlen_aligned = ALIGN(*packetlen, sizeof(u64));
> > +	return 0;
> > +}
> > +
> >  /**
> >   * vmbus_sendpacket_getid() - Send the specified buffer on the given channel
> >   * @channel: Pointer to vmbus_channel structure
> > @@ -1048,12 +1061,16 @@ int vmbus_sendpacket_getid(struct vmbus_channel
> > *channel, void *buffer,
> >  			   enum vmbus_packet_type type, u32 flags)
> >  {
> >  	struct vmpacket_descriptor desc;
> > -	u32 packetlen = sizeof(struct vmpacket_descriptor) + bufferlen;
> > -	u32 packetlen_aligned = ALIGN(packetlen, sizeof(u64));
> > +	u32 packetlen, packetlen_aligned;
> >  	struct kvec bufferlist[3];
> >  	u64 aligned_data = 0;
> >  	int num_vecs = ((bufferlen != 0) ? 3 : 1);
> > +	int ret;
> > 
> > +	ret = vmbus_calc_packetlen(sizeof(desc), bufferlen, &packetlen,
> > +				   &packetlen_aligned);
> > +	if (ret)
> > +		return ret;
> > 
> >  	/* Setup the descriptor */
> >  	desc.type = type; /* VmbusPacketTypeDataInBand; */
> > @@ -1113,9 +1130,12 @@ int vmbus_sendpacket_mpb_desc(struct vmbus_channel
> > *channel,
> >  	u32 packetlen_aligned;
> >  	struct kvec bufferlist[3];
> >  	u64 aligned_data = 0;
> > +	int ret;
> > 
> > -	packetlen = desc_size + bufferlen;
> > -	packetlen_aligned = ALIGN(packetlen, sizeof(u64));
> > +	ret = vmbus_calc_packetlen(desc_size, bufferlen, &packetlen,
> > +				   &packetlen_aligned);
> > +	if (ret)
> > +		return ret;
> > 
> >  	/* Setup the descriptor */
> >  	desc->type = VM_PKT_DATA_USING_GPA_DIRECT;
> > diff --git a/drivers/scsi/storvsc_drv.c b/drivers/scsi/storvsc_drv.c
> > index 58b6ae96d03f..3ee526788f7a 100644
> > --- a/drivers/scsi/storvsc_drv.c
> > +++ b/drivers/scsi/storvsc_drv.c
> > @@ -390,6 +390,18 @@ static void storvsc_on_channel_callback(void *context);
> >  #define STORVSC_MAX_PKT_SIZE (sizeof(struct vmpacket_descriptor) +\
> >  			      sizeof(struct vstor_packet))
> > 
> > +/*
> > + * Each I/O request is sent as a single VMBus packet that holds the PFN
> > + * array and a vstor_packet. Bound the transfer size so that the length
> > + * of that packet does not exceed VMBUS_MAX_PACKET_LEN, allowing one
> > + * extra PFN for a buffer that does not start on a page boundary.
> > + */
> > +#define STORVSC_MAX_PFN_COUNT ((VMBUS_MAX_PACKET_LEN -
> > 	\
> > +				sizeof(struct vmbus_packet_mpb_array) -	\
> > +				sizeof(struct vstor_packet)) / sizeof(u64))
> > +#define STORVSC_MAX_XFER_SIZE ((u32)((STORVSC_MAX_PFN_COUNT - 1) *	\
> > +				     HV_HYP_PAGE_SIZE))
> > +
> >  struct storvsc_cmd_request {
> >  	struct scsi_cmnd *cmd;
> > 
> > @@ -2063,6 +2075,7 @@ static int storvsc_probe(struct hv_device *device,
> >  	 * protecting it from any weird value.
> >  	 */
> >  	max_xfer_bytes = round_down(stor_device->max_transfer_bytes,
> > HV_HYP_PAGE_SIZE);
> > +	max_xfer_bytes = min(max_xfer_bytes, STORVSC_MAX_XFER_SIZE);
> >  	if (is_fc)
> >  		max_xfer_bytes = min(max_xfer_bytes, STORVSC_FC_MAX_XFER_SIZE);
> > 
> > diff --git a/include/linux/hyperv.h b/include/linux/hyperv.h
> > index a2b484679eb4..714f43c36703 100644
> > --- a/include/linux/hyperv.h
> > +++ b/include/linux/hyperv.h
> > @@ -362,6 +362,12 @@ struct vmpacket_descriptor {
> >  	u64 trans_id;
> >  } __packed;
> > 
> > +/*
> > + * len8 holds the total packet length in 8-byte units, which bounds the
> > + * size of a packet that can be sent on a VMBus channel.
> > + */
> > +#define VMBUS_MAX_PACKET_LEN	((u32)U16_MAX << 3)
> > +
> >  struct vmpacket_header {
> >  	u32 prev_pkt_start_offset;
> >  	struct vmpacket_descriptor descriptor;
> > --
> > 2.43.0
> > 

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608187;
	b=LdTOs9DFt/oVx8QCxB0DczRzquWnL55mwCKdz50XK8rEJ2g92x7v4M+nws/gmitk+6BD
	 cfrGcHAsEFRBen3iHJ2fJ3inYSAT2aKw7W+Rfm4n1eKJbGInAUASfo6wUys/2W9aqI2yF
	 HJEQ/ZM9MviOtV3UpPG2WSNuywrLgZrgUggx5WLi6Oz0uhC9nza1s9OAhTiPQyaEnQXxJ
	 Fqvp9apUnNZ6McsGPyIgL0AtM6Tns5MYa5kNM7N9rMY4KCtWBS9llTMcOFdWv/cAiR6BF
	 VlQvkvvcOhOjBjcnbl+hvtbhdlbW1gnySpNgZuy39BimMNKWZhzo4o/1mo8uPIkSJew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608187;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=4aw6/gkyRno6ZyzG7ByAVv2rmFHNOuk9czfgaV35Y1U=;
	b=hFIkE6Ye+nm7IpilqOxX+H2mXDrN9Prqntq4N+tGew05bYvkaXyuhHFG4908q7eYhWml
	 +ZUdr99bRkzjvqJWe2ScDdMbhZJkQWXrtIPjnCmvIfE7wsSPiwYENcfm9Vm6GhCnxCOjM
	 Dv/dDH5HYm6SWpmvOlVD5UJZIx1am/IvOd2YwGpNTPf+ku88ksrhQCEg3W4ZFpSGrEBta
	 sZVKTc9w6t+6TwUPzpscJr5Kcv4+p4K7vvnStznMgm6zNkaZZerpoLs2A6js/gVdN+URj
	 GkQ4Wf0vA6BAjyHx5CJNj9Pprd2tEJGEEGX1OdAyc8NRp8OeVTIdiO4zQ+4LTMOe9EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Mwa/P90n";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52381606A337;
	Fri, 18 Dec 2026 15:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52381606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mwa/P90n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797608186; x=1829144186;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=4aw6/gkyRno6ZyzG7ByAVv2rmFHNOuk9czfgaV35Y1U=;
  b=Mwa/P90nMuNjB2ME/m74J/fs/YAQeEDAJ56Mz/IUDLDoweF1ETJj1vp7
   B2LN2pSBaHd2dY1fvNahJFy0iQPYp+j5EZ3RIXLb2EXYJNPw6+mny9jIN
   E/KOKFBNUt33boJ9JutSK670ooBKJmKmauwoksgyJN9W5r6umteCzhhNp
   S/HEu9v0ELuBxnKBUOL+KJKFNJubNyDoGtza7GokdMHZEsRxqY5KSoN83
   fcfb0kMvttfdA1dTfDc/8dYfpsiK0n9SGBsVxfBsbsWc7+I+KGw+88JFk
   34u81IHX/OvDXbOIX2gFcQmJJRXozFqcaOrJltVGipCneROTQQgRYL6RK
   w==;
X-CSE-ConnectionGUID: zwQlfICjTKuhEQj2r5+qCA==
X-CSE-MsgGUID: 6m0N0PdyR7WxgITKD24yaA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6654807"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654807"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 07:36:08 -0800
X-CSE-ConnectionGUID: DF6tt19fSwKgMT41v22b1w==
X-CSE-MsgGUID: c5DVpK+LQQ6KadPJZjOAfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="20002046"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 18 Dec 2026 07:36:03 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xea00-000000004dt-1QHO;
	Fri, 18 Dec 2026 15:36:00 +0000
Date: Fri, 18 Dec 2026 16:35:27 +0100
From: kernel test robot <lkp@intel.com>
To: David Matlack <dmatlack@google.com>, amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: oe-kbuild-all@lists.linux.dev, Alexander Graf <graf@amazon.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <helgaas@kernel.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	David Matlack <dmatlack@google.com>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>,
	Josh Hilke <jrhilke@google.com>,
	Kenneth Feng <kenneth.feng@amd.com>, Lukas Wunner <lukas@wunner.de>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Oliver O'Halloran <oohall@gmail.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH v3 20/20] PCI: liveupdate: Add helpers to preserve struct
 pci_saved_state
Message-ID: <20261218163314.WGNCRBMm-lkp@intel.com>
References: <20261215215406.985352-21-dmatlack@google.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215215406.985352-21-dmatlack@google.com>

Hi David,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 507b1167dcd868ab7ad0fdb92051a723aa4bb44d]

url:    https://github.com/intel-lab-lkp/linux/commits/David-Matlack/scsi-stex-Don-t-use-pci_dev-saved_config_space-as-a-scratch-buffer/20261215-215347
base:   507b1167dcd868ab7ad0fdb92051a723aa4bb44d
patch link:    https://lore.kernel.org/r/20261215215406.985352-21-dmatlack%40google.com
patch subject: [PATCH v3 20/20] PCI: liveupdate: Add helpers to preserve struct pci_saved_state
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.1, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261218/20261218163314.WGNCRBMm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218163314.WGNCRBMm-lkp@intel.com/

All warnings (new ones prefixed by >>):

   [WARNING] /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode is defined 2 times: ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:364; ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:234
   [WARNING] /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode_index is defined 2 times: ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:373; ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:243
   [WARNING] /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   [WARNING] /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
   Using alabaster theme
>> Documentation/PCI/liveupdate:31: ./include/linux/kho/abi/pci.h:118: WARNING: Inline strong start-string without end-string. [docutils]
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:364; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:234
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:373; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:243
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
   Documentation/ABI/testing/sysfs-class-power-rt9467:1: WARNING: Inline emphasis start-string without end-string. [docutils]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FD5606A32F
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 15:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sz4dnVi4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrWwJ1720z3bsY;
	Sat, 19 Dec 2026 02:36:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797608192;
	cv=none; b=PWGHNEMiylPzHPSRtei9Hl+EPs/HloGSW0Db6rSaKUp0AQWLgdsUcBGBEauRjvsK7hyAHB//BFKXZUcAMB8dm04ZMaWfMOdAo6Jm/Dc+jl8zXD1xZEm18aKP508W2qG7UPnSzOlzUcxEIvGH8L5KAsazB6iiCWWNGqGXRWup651VhTrUcX6B2kmpsIyVqA91FYEYk5qk84vdjCetFiTBqe14Xu0u3WUtTOm5HP8T24iaTgfR1SdEukv1xRWHBz5Pn5xBFVp5ED+q/lPKVFcWcEBQ6JWInD5skBQJ6cSYcnYR8AlrjK/pDAtg5YdgxLGvSvGM/V5FP03r8MHC3tg38Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797608192; c=relaxed/relaxed;
	bh=4aw6/gkyRno6ZyzG7ByAVv2rmFHNOuk9czfgaV35Y1U=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=myd8qoU23Kw/Xv/uoG2LawP3o9krIFpM0gcBOdmgc0W1POSVH2WXwGR7RaJTglNdf3/bEPhMTrwsl1UcQ0M2KzVf+XX3Ab1QGOiIUoEylw8f89IhP2Og9rQyT3LYmIyqIfwY5Sf9dZwsKBk6mYJJjnoBgSufgOfCeV0naHBwanV8RJe4KakAuAy28o+EDliqA5Dr/sPbKAHQ3z1gN6V36U9aKl37JZ/E7zQHMxkrywRcvYAOswWVN8M4h6naUs2W6slyhFE971+SVuYFx14xzVWD14mNYjabH/QSOsm5MiQyICDQsNrgDco5rQRm1WRH0l8Ll1Xwp7qCihqzgAKjQw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sz4dnVi4; dkim-atps=neutral; spf=pass (client-ip=192.198.163.10; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sz4dnVi4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.10; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrWwD6t4Fz3bW7
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 02:36:27 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797608190; x=1829144190;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=4aw6/gkyRno6ZyzG7ByAVv2rmFHNOuk9czfgaV35Y1U=;
  b=Sz4dnVi4MvGZo25lW+07iXcgFE5fUxZCOCPoj5Ek1/aIEFaipDSBOtha
   rlqGy4tiv08xc2gLuCj4pn7j5RGWj+FiGxgmZSxd4LsoyU9pIgy8fhsaA
   qNL5xTtRPwDQXT58lGHj0u2ACvIm8SvF0FIQiaNNCwYSjlk+xnlyc/Exp
   HQ+LSR/TD4QfayH52ASPpsHVjNO5wnPTRfQvJpa7Gg0VJ9cl94/MP8ahc
   yIo1l4ybeZNbq8jDOzDr5/P/K1NBlrkgWyBi+AjeO0m5oYrMxyfwObfs3
   sjCxo4eiQazO5mT9xmK+vmAB2RFSS7Wv6MoHgMPUsGtaLAmHlnQLdU2YJ
   g==;
X-CSE-ConnectionGUID: DLvAEitWQpCaTzG/V46z8w==
X-CSE-MsgGUID: aNL5mWM9SjiVyx4SrfnZTg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6654822"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654822"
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
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215215406.985352-21-dmatlack@google.com>
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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


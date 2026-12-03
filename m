Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526C0606A32F
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 05:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SM303AF5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg3fw3Jc1z2xL4;
	Thu, 03 Dec 2026 16:52:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796277128;
	cv=none; b=cr0/HmN9BC4CUMp2LEvt/r6z/0+fkkoPvSw9Wpb2z+wuXYv10XnacRpmYbM7b3r2VKxz8g6lV2+EYvoHXl3yTc+oiA2sy1lEtts/GqSp9TOFuVII6f9UPMELLowtfc3eDmyaqHU+e5QgHISeExZSR7IGqE+hmGBGjQQHmTcGBYZszWTSNWVmgzs3VazghpP/rRivVhfjZS6AZRs6yw4FkhUn5gCAqR2w/bFnc91q1WU1OiL4xL6bOqSiw89wWXDryz0szG1GU1t2hwTj0eTmuUGXjsIBXaAlLOysghfiErP/NFm5AU3hu1Bqw79KQEWDBBh119QGVIu9dTXc44VycA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796277128; c=relaxed/relaxed;
	bh=7IBGHUpdgqxlG8Ib4SYPgG9YymN1D+dfFEnn8TwosIE=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=U+2GYsKB7T1dumoHXzA1ixM4XhbpQxrv+aT2lcsyj6x3qGw84l9M1JADKmQ9zLRzO/pbFl7rx30xJNt1MNj7ay/4gCtXZ2s2iMJ4o9brjCgykRWCN6Quk0b/V2GQIlDZ6a/jO6dztzQtsBreqXyDfcSuwWYGzAUpfWiJrfdMO1h7lNGYm7n6srAMQfi2vukNBTz3oXlJHJ+1zDlMWvGRzviFi8WbgXUrq8C6qiglbFs6zmgTryL4TivE+0qGH7yz+B8hxTxGcx53E71Us4KciEJIHYALqN+RakD/Hi2LLxRGKwKipMf3ktJB3Noe9YB2q5XXwAcETVMT5391RlVWoA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SM303AF5; dkim-atps=neutral; spf=pass (client-ip=192.198.163.12; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SM303AF5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.12; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg3ft14FGz2xGr
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 16:52:04 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796277126; x=1827813126;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7IBGHUpdgqxlG8Ib4SYPgG9YymN1D+dfFEnn8TwosIE=;
  b=SM303AF5LaaYVN1ndYwEg0Y4KlmN/cGOap6/8DN3j5/iEG0BgS3mPBw6
   j1qnfM6FHxi/WI6VOSb73GCFlkj/xpPH6drt4uPIg+kckubsfx6Nbsw+U
   +g5THSgCTDps20bKuxJm8/XmqjW48BkYrhS4pyAaGdlSAGQyvlvwYUx8x
   9A+YsEvs9uZ4jIIX9u8+PTGriLSg/8CksKKEPLhW8oPbLpwtzGEsCY42m
   3CtoycVfrcugTX1qTsqQrsnOBrQ2WeoPl4oH6yLi8TAET6uNE5YRQ6PEk
   0FIEY8WJDDGuZHj6773L458oX8o6ids+uoUs09YTSIBJA/1LYPDWzNvkJ
   Q==;
X-CSE-ConnectionGUID: ZejEofx2TyO2Q23CAbCV2Q==
X-CSE-MsgGUID: lVSAxwAgRMiyjzQXu1WIHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5126277"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5126277"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 21:51:57 -0800
X-CSE-ConnectionGUID: JJ/tFzfRRayavg3o64vK1g==
X-CSE-MsgGUID: Og8FnRNITseTdAo1xT60Ug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13704351"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 02 Dec 2026 21:51:53 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYzjR-00000001h0d-3LC2;
	Thu, 03 Dec 2026 05:51:49 +0000
Date: Thu, 3 Dec 2026 13:51:30 +0800
From: kernel test robot <lkp@intel.com>
To: Shivang Upadhyay <shivangu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
	jpoimboe@kernel.org, peterz@infradead.org, shivangu@linux.ibm.com,
	ardb@kernel.org, will@kernel.org, sv@linux.ibm.com,
	joe.lawrence@redhat.com, song@kernel.org, mingo@kernel.org,
	mbenes@suse.cz
Subject: Re: [PATCH v3 10/11] powerpc: Always build objtool for powerpc
Message-ID: <20261203134446.vzB3KVC8-lkp@intel.com>
References: <20261202074059.899491-11-shivangu@linux.ibm.com>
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
In-Reply-To: <20261202074059.899491-11-shivangu@linux.ibm.com>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shivang,

kernel test robot noticed the following build errors:

[auto build test ERROR on powerpc/next]
[also build test ERROR on powerpc/fixes linus/master v7.4-rc5 next-20261202]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Shivang-Upadhyay/objtool-Make-symbol-offsets-section-relative-in-linked-objects/20261202-131048
base:   https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git next
patch link:    https://lore.kernel.org/r/20261202074059.899491-11-shivangu%40linux.ibm.com
patch subject: [PATCH v3 10/11] powerpc: Always build objtool for powerpc
config: powerpc64-randconfig-1001-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203134446.vzB3KVC8-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203134446.vzB3KVC8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203134446.vzB3KVC8-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld.lld: warning: address (0xc000000000000100) of section .text is not a multiple of alignment (4096)
   ld.lld: warning: address (0xc000000000000100) of section .text is not a multiple of alignment (4096)
   ld.lld: warning: address (0xc000000000000100) of section .text is not a multiple of alignment (4096)
   ld.lld: warning: address (0xc000000000000100) of section .text is not a multiple of alignment (4096)
>> make[4]: *** [arch/powerpc/Makefile.postlink:48: vmlinux.unstripped] Error 255 shuffle=359930169
--
>> vmlinux.unstripped: error: objtool: _etext(): can't find starting instruction

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


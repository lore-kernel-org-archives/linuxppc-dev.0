Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94367606A325
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 19:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NdqZRZTJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfB3R0zGjz3fGR;
	Wed, 02 Dec 2026 06:36:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796153811;
	cv=none; b=oPWHr+xpi0QGtYKf2FEPVbdEaoS7GDz8tu0DhN+7OftfJSD2TJIbJvd9vNDspL0W4Fo+UqZDC3J5GPOlKu7+5iLVGFDYbRMhzICMHGzJIg0noWsm0wAawFoSwZw+csu4A+YeEBSHOEsVoRyiRsefscSPiKC5+Cf7t8ls0XnfitOphrvasMnkD6DtTWrcGVLHO1YnaQ2jddZ3GbpFYgL8HB0n8uX9p+fKWb2rldWw0xOS+Pw7753hJT6zuuTZmPcbGsQiAuWNm7TfDJEgO8XQkx3+FosNfucbCSy7x96bM0J1qjYb9Ta0ZC+WGJXbzm0CEAafLxkmNZZUIZQAEj+gew==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796153811; c=relaxed/relaxed;
	bh=omn53Vu7VOFMH865Lv8+8JT5Fg/Q08DZ1IXOmh2xbhY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=AuSJTp+HmBVdc/Gg2Jw16OtcoWSKNSZpP319CLsoZV4CvDLc9S3yimJ9m1YESbmv5p/0oOOC0ftyO41ULUd5A1L0GoZlKc34fRISCXy4IislhcjnjaPrkxh9WcwiY5Ylnk85hkrgjmetn5zZ05B/wiZKW+fyefngJdDw0/q9+LMOIZZ7oin38vdZ+X36XU4hEmj3Bj7o1TMoji0KDhbpq/usNT/ktLE9Tu/baTS/O67y8VgiJAdIwhCupxtQtPM5btactas3ohSv4wS1kj2a0mlOhbJjG5qmO2FM2CZNMDDDU4NugV/Z8fyIKsST6MzGOIhH0Ux+OlQK/Txqb/D+6A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NdqZRZTJ; dkim-atps=neutral; spf=pass (client-ip=198.175.65.11; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NdqZRZTJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=198.175.65.11; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfB3N0T5Cz3fFx
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 06:36:46 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796153808; x=1827689808;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=omn53Vu7VOFMH865Lv8+8JT5Fg/Q08DZ1IXOmh2xbhY=;
  b=NdqZRZTJG1XmwMjHQ3AbCANhsQDhcIcd33MZ7seU26WpZx08vVWuRqVQ
   rcDq4iEy37xEPNJqWFRUc9JKNuz3Uudsg4oZ2QY1/7DVc/fJED6H9a+MY
   Tdzt9kdHfmkBsTQ3TUJWVftf6M+tr9i6LjnxGpXW28wlrGYN9nhAIAh5c
   ggO6vV8geFuhPY9UfKfweQjFxJi015fJMZK+XCSmStaqrWz1XWt73cO7D
   8+20WaD+3U28fgPWP7LsI91Y/E5hO4WgscuGsuBOl5V12TnrHq2cOKdPL
   qVwN6lQRTs+0s0KVZgS6RWKpZlnJx9/4wdBckfm2LjbMJpPGIVqi0n531
   Q==;
X-CSE-ConnectionGUID: jWxbz8RUROaWs+P8IiNdig==
X-CSE-MsgGUID: Q41i9FVbRZmQvollOlFuQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4944741"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4944741"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 11:36:43 -0800
X-CSE-ConnectionGUID: QfXIuWg7Rf6iB8D/7RLJSA==
X-CSE-MsgGUID: DTDYLRjPShqxDi43RW7bOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13305407"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 01 Dec 2026 11:36:37 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYTeT-00000001djR-38CQ;
	Tue, 01 Dec 2026 19:36:33 +0000
Date: Wed, 2 Dec 2026 03:36:30 +0800
From: kernel test robot <lkp@intel.com>
To: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
	bpf@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, rostedt@goodmis.org, mhiramat@kernel.org,
	mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org,
	frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com,
	will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
	npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org,
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
	ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 22/22] compiler_types: Move notrace from inline to
 __always_inline
Message-ID: <20261202033105.e8mULFe5-lkp@intel.com>
References: <20261201042201.3199928-23-song@kernel.org>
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
In-Reply-To: <20261201042201.3199928-23-song@kernel.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Song,

kernel test robot noticed the following build errors:

[auto build test ERROR on fe6ff8d5d675c01793b9f051d16055dd4aa75244]

url:    https://github.com/intel-lab-lkp/linux/commits/Song-Liu/x86-paravirt-Mark-native-pv_ops-helpers-notrace/20261130-202140
base:   fe6ff8d5d675c01793b9f051d16055dd4aa75244
patch link:    https://lore.kernel.org/r/20261201042201.3199928-23-song%40kernel.org
patch subject: [PATCH v3 22/22] compiler_types: Move notrace from inline to __always_inline
config: powerpc-randconfig-1000-20261201 (https://download.01.org/0day-ci/archive/20261202/20261202033105.e8mULFe5-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202033105.e8mULFe5-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202033105.e8mULFe5-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   In file included from arch/powerpc/boot/../../../lib/decompress_unxz.c:242,
                    from arch/powerpc/boot/decompress.c:37:
>> arch/powerpc/boot/../../../lib/xz/xz_dec_lzma2.c:511:24: error: expected ';' before 'void'
     511 | static __always_inline void rc_normalize(struct rc_dec *rc)
         |                        ^~~~
>> arch/powerpc/boot/../../../lib/xz/xz_dec_lzma2.c:530:24: error: expected ';' before 'int'
     530 | static __always_inline int rc_bit(struct rc_dec *rc, uint16_t *prob)
         |                        ^~~
   In file included from <command-line>:
>> include/linux/compiler_attributes.h:59:83: error: unknown type name 'notrace'
      59 | #define __always_inline                 inline __attribute__((__always_inline__)) notrace
         |                                                                                   ^~~~~~~
   arch/powerpc/boot/../../../lib/xz/xz_dec_lzma2.c:552:8: note: in expansion of macro '__always_inline'
     552 | static __always_inline uint32_t rc_bittree(struct rc_dec *rc,
         |        ^~~~~~~~~~~~~~~
>> arch/powerpc/boot/../../../lib/xz/xz_dec_lzma2.c:552:33: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'rc_bittree'
     552 | static __always_inline uint32_t rc_bittree(struct rc_dec *rc,
         |                                 ^~~~~~~~~~
   arch/powerpc/boot/../../../lib/xz/xz_dec_lzma2.c:568:24: error: expected ';' before 'void'
     568 | static __always_inline void rc_bittree_reverse(struct rc_dec *rc,
         |                        ^~~~
   arch/powerpc/boot/../../../lib/xz/xz_dec_lzma2.c: In function 'lzma_literal':
>> arch/powerpc/boot/../../../lib/xz/xz_dec_lzma2.c:626:26: warning: implicit declaration of function 'rc_bittree'; did you mean 'rc_bit'? [-Wimplicit-function-declaration]
     626 |                 symbol = rc_bittree(&s->rc, probs, 0x100);
         |                          ^~~~~~~~~~
         |                          rc_bit


vim +/notrace +59 include/linux/compiler_attributes.h

    45	
    46	/*
    47	 * Note: users of __always_inline currently do not write "inline" themselves,
    48	 * which seems to be required by gcc to apply the attribute according
    49	 * to its docs (and also "warning: always_inline function might not be
    50	 * inlinable [-Wattributes]" is emitted).
    51	 *
    52	 * The compiler still emits an out-of-line copy of an __always_inline function
    53	 * when its address is taken or when it has external linkage. These functions
    54	 * are often used by code that must not be traced, so mark them notrace.
    55	 *
    56	 *   gcc: https://gcc.gnu.org/onlinedocs/gcc/Common-Function-Attributes.html#index-always_005finline-function-attribute
    57	 * clang: mentioned
    58	 */
  > 59	#define __always_inline                 inline __attribute__((__always_inline__)) notrace
    60	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


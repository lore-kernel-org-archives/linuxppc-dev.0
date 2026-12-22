Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D26606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 14:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=f1aPimcc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtypx2Kbjz2xF8;
	Wed, 23 Dec 2026 01:55:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797951321;
	cv=none; b=gK7I2ED/PzJGhLYYfayifAQ2rrPt1I3Cn4FxSO8t9EhX57XhQtgKbDvR3XW45T8N0x7tsAfoqTw2wtolD2lVB65cwIOswq0bGgKJjVfH2LEwW4tQBRXshsrv3YmvLdZekSytUlZ23cIuqrbH3AfqoC/Ra75LmIBCAcgQIXMrFabw4FNS0G0HUgTxk52Hn1q2Up9va2iVMGMgVsAxVlKzU5JeP6xspsSrIjhqw0jA1AN/bQiRzIfjtbM3HumzgmGdF/A8pLLM7fp1WmZroJGiRahl2EcB7uM7ZyqLUiKlY1j0/ADr7S1ubu4F2VmbiFFPM3Ia9rLaiVHhslX4TErVEg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797951321; c=relaxed/relaxed;
	bh=EmnUDOTRHGt5qWOdBo+0aqgpNh0Rt646ny/kbZDb2Lk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=E14ysynjJQG6E12rfphrcn3/CIhzInBMVRLzAcnacPG/arcWfyy3iMZr2VXRzxNVDIJYW8eoNYcH4zelzeILcaEC0wUHF5SWbv0qk2oxf6j4jVOMJrN9C0IASXQ91NBh/wSAZferEGLynLwGPx12hfp4kRs3ryDQpQrQ23mlM2w5yukaQglk4mpw12ImxwNdV51xcwIDV8ubfuiIVaFr4Zlxu/fM2SBmUezqbmKUBMBiWSnmEAzI3oxPEkzvZpBDqSSpMnb7gQPLL+i5DYw/G7/JP0yukus8mfSJpCFQqrRuJZ/mhPuBMcTIyha4QOrez1UKaNF+luE66ZOf2pp1Ug==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com; dkim=pass (2048-bit key; secure) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=f1aPimcc; dkim-atps=neutral; spf=pass (client-ip=194.117.254.33; helo=mail.zeus03.de; envelope-from=wsa+renesas@sang-engineering.com; receiver=lists.ozlabs.org) smtp.mailfrom=sang-engineering.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=f1aPimcc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=sang-engineering.com (client-ip=194.117.254.33; helo=mail.zeus03.de; envelope-from=wsa+renesas@sang-engineering.com; receiver=lists.ozlabs.org)
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtypn5S96z3bV5
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 01:55:11 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=EmnU
	DOTRHGt5qWOdBo+0aqgpNh0Rt646ny/kbZDb2Lk=; b=f1aPimccUiHnj8JAG8Ce
	JwG6ZwWDUbgij+ZNMxQiqi6r3v7Ui6+3OyxEfjcxzgD/1wEiSNZBS9/93001CWW/
	9RecnfvqiEg/mfC1ymOhuj7l73wV6dQMfcfGLltE3W3bnMT+RFoiz/I06eSBz9yz
	obb8BbmR1GQijP/QOxKhj9+awHv2Je60/3Pi7vH352eDiuXtiOhYmLF5IdlrwM8S
	eqBsQeb9301G9EW0h+ZOOL6aVFDcvVWqpGBH+APxs66OhWvBsMbiVogEBCDClWvG
	4XeTdgyEXhWCEIjrXOEQMrDXoCw9jQhO/xygaWP4apIFdBS1t8Wadx0wJEf6sUos
	ig==
Received: (qmail 2106652 invoked from network); 22 Dec 2026 15:55:00 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 22 Dec 2026 15:55:00 +0100
X-UD-Smtp-Session: l3s3148p1@kV+VKDpjTJEujnvT
Date: Tue, 22 Dec 2026 15:55:00 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Erhard Furtner <erhard_f@mailbox.org>,
	Yige Jiang <yigejiang86@gmail.com>
Cc: Wolfram Sang <wsa@kernel.org>, linuxppc-dev@lists.ozlabs.org,
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] macintosh: therm_windtunnel: Fix i2c adapter reference
 leak in probe
Message-ID: <ayqPRJyxVuGRWEJn@shikoro>
References: <rc-b1-20261110-vc-23-41d00428efcb@gmail.com>
 <awbBRG6VMVKn0Dor@ninjato>
 <c011d204-9b0a-40ac-935b-75be000b087c@mailbox.org>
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
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="0BeLOy6mJa2WfAVg"
Content-Disposition: inline
In-Reply-To: <c011d204-9b0a-40ac-935b-75be000b087c@mailbox.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UPPERCASE_50_75 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0BeLOy6mJa2WfAVg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 11:54:47PM +0100, Erhard Furtner wrote:
> On 11/25/26 12:06, Wolfram Sang wrote:
> > On Wed, Nov 25, 2026 at 05:03:43PM +0800, Yige Jiang wrote:
> > > therm_of_probe() walks the i2c adapters with i2c_get_adapter() and
> > > drops each reference with i2c_put_adapter() before taking the next on=
e.
> > > Once do_attach() has started the control loop, however, it returns 0
> > > while still holding the reference to the current adapter. The pointer
> > > is not stored anywhere, so that reference is never dropped. This
> > > happens on every successful probe, including after an unbind/rebind of
> > > the platform device, and the extra device reference would make
> > > i2c_del_adapter() for that bus wait forever for the adapter device to
> > > be released.
> > >=20
> > > The driver does not use the adapter after do_attach() returns; the
> > > sensor clients it talks to afterwards are children of the adapter and
> > > are unregistered by i2c_del_adapter(). Drop the reference right after
> > > do_attach(), before checking x.running.
> > >=20
> > > Fixes: 3e7bed52719d ("macintosh: therm_windtunnel: drop using attach_=
adapter")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> >=20
> > I require tests on HW for this one. Windtunnel support has always been
> > very fragile.
>=20
> I applied the patch on top of v7.4 and tested it on my G4 DP. Additionall=
y added DEBUG_OBJECTS=3Dy, DEBUG_OBJECTS_TIMERS=3Dy, DEBUG_KOBJECT_RELEASE=
=3Dy, PROVE_LOCKING=3Dy, DEBUG_ATOMIC_SLEEP=3Dy to the kernel .config.
>=20
> The G4 boots up fine without hickups seen in dmesg.
>=20
>  # modprobe -r therm_windtunnel
>  # echo "i2c-powermac.4" > /sys/bus/platform/drivers/i2c-powermac/unbind
>=20
> # echo "i2c-powermac.4" > /sys/bus/platform/drivers/i2c-powermac/bind (wh=
ich loads therm_windtunnel by itself)
> # echo "i2c-powermac.4" > /sys/bus/platform/drivers/i2c-powermac/unbind
>=20
> works fine according to dmesg:

Well, first of all, thank you for testing!

Yige Jiang, any idea what Erhard could test on top of this tests?

>=20
> [ 1535.052053] kobject: 'therm_windtunnel' (c40ca500): kobject_release, p=
arent c284b56c (delayed 900)
> [ 1535.052312] kobject: 'temperature' (c40cb400): kobject_release, parent=
 c221256c (delayed 900)
> [ 1535.055847] kobject: 'temperature' (c5354c10): kobject_release, parent=
 00000000 (delayed 1200)
> [ 1535.096850] kobject: 'drivers' (c31c0e00): kobject_release, parent f2d=
95208 (delayed 600)
> [ 1535.096903] kobject: 'holders' (c31c1280): kobject_release, parent f2d=
95208 (delayed 1200)
> [ 1539.189486] kobject: 'therm_windtunnel' (f2d95208): kobject_release, p=
arent c2837cec (delayed 600)
> [ 1541.517786] kobject: '4-002c' (c3367020): kobject_release, parent 0000=
0000 (delayed 300)
> [ 1541.518995] kobject: '4-0065' (c3360420): kobject_release, parent 0000=
0000 (delayed 600)
> [ 1541.520454] kobject: '4-0049' (c3363420): kobject_release, parent 0000=
0000 (delayed 600)
> [ 1541.521344] kobject: 'i2c-4' (c22a68c0): kobject_release, parent 00000=
000 (delayed 300)
> [ 1610.915037] PowerMac i2c bus uni-n 0 registered
> [ 1611.019155] ADM1030 fan controller [@2c]
> [ 1611.022056] DS1775 digital thermometer [@49]
> [ 1611.022086] Temp: 58.8 C
> [ 1611.022097]   Hyst: 70.0 C
> [ 1611.022110]   OS: 75.0 C
> [ 1619.189211] CPU-temp: 58.8 C
> [ 1619.189297] , Case: 34.1 C
> [ 1619.189312] ,  Fan: 5 (tuned -6)
> [ 1622.760677] kobject: '4-002c' (c78fa820): kobject_release, parent 0000=
0000 (delayed 900)
> [ 1622.761489] kobject: '4-0065' (c78f8420): kobject_release, parent 0000=
0000 (delayed 900)
> [ 1622.763240] kobject: '4-0049' (c78fd820): kobject_release, parent 0000=
0000 (delayed 1200)
> [ 1622.763887] kobject: 'i2c-4' (c22a68c0): kobject_release, parent 00000=
000 (delayed 600)
>=20
> but - this is also true for the same build without the patch applied. I d=
on't see any effect of the patch so far.
>=20
> Any additional flags I could use for testing or which would show me the p=
roblematic behavior without the patch?
>=20
> Kernel .config attached.
>=20
> Greetings,
> Erhard

> #
> # Automatically generated file; DO NOT EDIT.
> # Linux/powerpc 7.4.0 Kernel Configuration
> #
> CONFIG_CC_VERSION_TEXT=3D"clang version 23.1.6"
> CONFIG_GCC_VERSION=3D0
> CONFIG_CC_IS_CLANG=3Dy
> CONFIG_CLANG_VERSION=3D230106
> CONFIG_AS_IS_LLVM=3Dy
> CONFIG_AS_VERSION=3D230106
> CONFIG_LD_VERSION=3D0
> CONFIG_LD_IS_LLD=3Dy
> CONFIG_LLD_VERSION=3D230106
> CONFIG_RUSTC_VERSION=3D109901
> CONFIG_RUSTC_LLVM_VERSION=3D230101
> CONFIG_RUSTC_LLVM_MAJOR_VERSION=3D23
> CONFIG_RUSTC_CLANG_LLVM_COMPATIBLE=3Dy
> CONFIG_CC_HAS_ASM_GOTO_OUTPUT=3Dy
> CONFIG_CC_HAS_ASM_GOTO_TIED_OUTPUT=3Dy
> CONFIG_TOOLS_SUPPORT_RELR=3Dy
> CONFIG_CC_HAS_ASM_INLINE=3Dy
> CONFIG_CC_HAS_ASSUME=3Dy
> CONFIG_CC_HAS_NO_PROFILE_FN_ATTR=3Dy
> CONFIG_CC_OPT_ZERO_INIT_PADDING_BITS=3D""
> CONFIG_CC_OPT_NO_ADDRSIG=3D"-fno-addrsig"
> CONFIG_CC_OPT_DIAGNOSTICS_SHOW_CONTEXT=3D""
> CONFIG_CC_OPT_DIAGNOSTICS_SHOW_INLINING_CHAIN=3D"-fdiagnostics-show-inlin=
ing-chain"
> CONFIG_CC_OPT_STRICT_FLEX_ARRAYS=3D"-fstrict-flex-arrays=3D3"
> CONFIG_CC_OPT_ALLOW_STORE_DATA_RACES_PARAM=3D""
> CONFIG_CC_OPT_NO_ALLOW_STORE_DATA_RACES=3D""
> CONFIG_LD_OPT_FORCE_GROUP_ALLOCATION=3D"--force-group-allocation"
> CONFIG_LD_OPT_NO_WARN_RWX_SEGMENTS=3D""
> CONFIG_CC_OPT_WNO_ADDRESS_OF_PACKED_MEMBER=3D"-Wno-address-of-packed-memb=
er"
> CONFIG_CC_OPT_WNO_FORMAT_OVERFLOW_NON_KPRINTF=3D"-Wno-format-overflow-non=
-kprintf"
> CONFIG_CC_OPT_WNO_FORMAT_TRUNCATION_NON_KPRINTF=3D"-Wno-format-truncation=
-non-kprintf"
> CONFIG_CC_OPT_WNO_DEFAULT_CONST_INIT_UNSAFE=3D"-Wno-default-const-init-un=
safe"
> CONFIG_CC_OPT_WNO_DANGLING_POINTER=3D""
> CONFIG_CC_OPT_WVLA_LARGER_THAN=3D""
> CONFIG_CC_OPT_WNO_UNTERMINATED_STRING_INITIALIZATION=3D"-Wno-unterminated=
-string-initialization"
> CONFIG_CC_OPT_WERROR_DESIGNATED_INIT=3D""
> CONFIG_CC_OPT_WENUM_CONVERSION=3D"-Wenum-conversion"
> CONFIG_CC_OPT_WNO_PACKED_NOT_ALIGNED=3D""
> CONFIG_CC_OPT_WNO_FORMAT_OVERFLOW=3D"-Wno-format-overflow"
> CONFIG_CC_OPT_WNO_STRINGOP_TRUNCATION=3D""
> CONFIG_CC_OPT_WNO_CONSTANT_LOGICAL_OPERAND=3D"-Wno-constant-logical-opera=
nd"
> CONFIG_CC_OPT_WNO_UNSEQUENCED_VOLATILE=3D""
> CONFIG_CC_HAS_COUNTED_BY=3Dy
> CONFIG_CC_HAS_COUNTED_BY_PTR=3Dy
> CONFIG_CC_HAS_ALLOC_TOKEN=3Dy
> CONFIG_CC_HAS_MULTIDIMENSIONAL_NONSTRING=3Dy
> CONFIG_CC_OPT_INLINE_MEMSET=3D"-mllvm -max-store-memset=3D4294967294"
> CONFIG_LD_CAN_USE_KEEP_IN_OVERLAY=3Dy
> CONFIG_RUSTC_HAS_UNNECESSARY_TRANSMUTES=3Dy
> CONFIG_RUSTC_HAS_FILE_WITH_NUL=3Dy
> CONFIG_RUSTC_HAS_FILE_AS_C_STR=3Dy
> CONFIG_RUSTC_HAS_SUSPICIOUS_RUNTIME_SYMBOL_DEFINITIONS=3Dy
> CONFIG_PAHOLE_VERSION=3D0
> CONFIG_IRQ_WORK=3Dy
> CONFIG_BUILDTIME_TABLE_SORT=3Dy
> CONFIG_THREAD_INFO_IN_TASK=3Dy
>=20
> #
> # General setup
> #
> CONFIG_INIT_ENV_ARG_LIMIT=3D32
> # CONFIG_COMPILE_TEST is not set
> CONFIG_WERROR=3Dy
> CONFIG_LOCALVERSION=3D"-PMacG4"
> # CONFIG_LOCALVERSION_AUTO is not set
> CONFIG_BUILD_SALT=3D""
> CONFIG_HAVE_KERNEL_GZIP=3Dy
> CONFIG_HAVE_KERNEL_XZ=3Dy
> CONFIG_KERNEL_GZIP=3Dy
> # CONFIG_KERNEL_XZ is not set
> CONFIG_DEFAULT_INIT=3D""
> CONFIG_DEFAULT_HOSTNAME=3D"(none)"
> CONFIG_SYSVIPC=3Dy
> CONFIG_SYSVIPC_SYSCTL=3Dy
> CONFIG_POSIX_MQUEUE=3Dy
> CONFIG_POSIX_MQUEUE_SYSCTL=3Dy
> CONFIG_WATCH_QUEUE=3Dy
> CONFIG_CROSS_MEMORY_ATTACH=3Dy
> # CONFIG_AUDIT is not set
> CONFIG_HAVE_ARCH_AUDITSYSCALL=3Dy
>=20
> #
> # IRQ subsystem
> #
> CONFIG_GENERIC_IRQ_SHOW=3Dy
> CONFIG_GENERIC_IRQ_SHOW_LEVEL=3Dy
> CONFIG_GENERIC_IRQ_MIGRATION=3Dy
> CONFIG_IRQ_DOMAIN=3Dy
> CONFIG_IRQ_DOMAIN_HIERARCHY=3Dy
> CONFIG_IRQ_DOMAIN_NOMAP=3Dy
> CONFIG_GENERIC_MSI_IRQ=3Dy
> CONFIG_IRQ_FORCED_THREADING=3Dy
> CONFIG_SPARSE_IRQ=3Dy
> # CONFIG_GENERIC_IRQ_DEBUGFS is not set
> # CONFIG_REFCOUNT_INTERRUPT_KUNIT_TEST is not set
> # end of IRQ subsystem
>=20
> CONFIG_GENERIC_CLOCKEVENTS=3Dy
> CONFIG_ARCH_HAS_TICK_BROADCAST=3Dy
> CONFIG_GENERIC_CLOCKEVENTS_BROADCAST=3Dy
> CONFIG_GENERIC_CMOS_UPDATE=3Dy
> CONFIG_HAVE_POSIX_CPU_TIMERS_TASK_WORK=3Dy
> CONFIG_POSIX_CPU_TIMERS_TASK_WORK=3Dy
> CONFIG_TIME_KUNIT_TEST=3Dm
> CONFIG_CONTEXT_TRACKING=3Dy
> CONFIG_CONTEXT_TRACKING_IDLE=3Dy
>=20
> #
> # Timers subsystem
> #
> CONFIG_TICK_ONESHOT=3Dy
> CONFIG_NO_HZ_COMMON=3Dy
> # CONFIG_HZ_PERIODIC is not set
> CONFIG_NO_HZ_IDLE=3Dy
> # CONFIG_NO_HZ_FULL is not set
> # CONFIG_NO_HZ is not set
> CONFIG_HIGH_RES_TIMERS=3Dy
> # CONFIG_POSIX_AUX_CLOCKS is not set
> # end of Timers subsystem
>=20
> CONFIG_BPF=3Dy
> CONFIG_HAVE_EBPF_JIT=3Dy
> CONFIG_ARCH_WANT_DEFAULT_BPF_JIT=3Dy
>=20
> #
> # BPF subsystem
> #
> CONFIG_BPF_SYSCALL=3Dy
> CONFIG_BPF_JIT=3Dy
> CONFIG_BPF_JIT_ALWAYS_ON=3Dy
> CONFIG_BPF_JIT_DEFAULT_ON=3Dy
> CONFIG_BPF_UNPRIV_DEFAULT_OFF=3Dy
> CONFIG_BPF_CRYPTO=3Dy
> # CONFIG_BPF_PRELOAD is not set
> # end of BPF subsystem
>=20
> CONFIG_PREEMPT_BUILD=3Dy
> CONFIG_ARCH_HAS_PREEMPT_LAZY=3Dy
> # CONFIG_PREEMPT is not set
> CONFIG_PREEMPT_LAZY=3Dy
> CONFIG_PREEMPT_COUNT=3Dy
> CONFIG_PREEMPTION=3Dy
> # CONFIG_PREEMPT_DYNAMIC is not set
>=20
> #
> # CPU/Task time and stats accounting
> #
> CONFIG_TICK_CPU_ACCOUNTING=3Dy
> # CONFIG_VIRT_CPU_ACCOUNTING_NATIVE is not set
> # CONFIG_VIRT_CPU_ACCOUNTING_GEN is not set
> # CONFIG_IRQ_TIME_ACCOUNTING is not set
> CONFIG_BSD_PROCESS_ACCT=3Dy
> CONFIG_BSD_PROCESS_ACCT_V3=3Dy
> CONFIG_TASKSTATS=3Dy
> CONFIG_TASK_DELAY_ACCT=3Dy
> CONFIG_TASK_XACCT=3Dy
> CONFIG_TASK_IO_ACCOUNTING=3Dy
> # CONFIG_PSI is not set
> # end of CPU/Task time and stats accounting
>=20
> CONFIG_CPU_ISOLATION=3Dy
>=20
> #
> # RCU Subsystem
> #
> CONFIG_TREE_RCU=3Dy
> # CONFIG_RCU_EXPERT is not set
> CONFIG_TREE_SRCU=3Dy
> CONFIG_NEED_SRCU_NMI_SAFE=3Dy
> CONFIG_TASKS_RCU_GENERIC=3Dy
> CONFIG_NEED_TASKS_RCU=3Dy
> CONFIG_TASKS_RCU=3Dy
> CONFIG_TASKS_TRACE_RCU=3Dy
> CONFIG_RCU_STALL_COMMON=3Dy
> CONFIG_RCU_NEED_SEGCBLIST=3Dy
> CONFIG_RCU_DEFER=3Dy
> # end of RCU Subsystem
>=20
> # CONFIG_IKCONFIG is not set
> # CONFIG_IKHEADERS is not set
> CONFIG_LOG_BUF_SHIFT=3D16
> CONFIG_LOG_CPU_MAX_BUF_SHIFT=3D13
> # CONFIG_PRINTK_INDEX is not set
>=20
> #
> # Scheduler features
> #
> # CONFIG_SCHED_PROXY_EXEC is not set
> # end of Scheduler features
>=20
> CONFIG_CC_IMPLICIT_FALLTHROUGH=3D"-Wimplicit-fallthrough"
> CONFIG_CC_MS_EXTENSIONS=3D"-fms-anonymous-structs"
> CONFIG_GCC10_NO_ARRAY_BOUNDS=3Dy
> CONFIG_GCC_NO_STRINGOP_OVERFLOW=3Dy
> # CONFIG_SCHED_CACHE is not set
> CONFIG_SLAB_OBJ_EXT=3Dy
> CONFIG_CGROUPS=3Dy
> CONFIG_PAGE_COUNTER=3Dy
> # CONFIG_CGROUP_FAVOR_DYNMODS is not set
> CONFIG_MEMCG=3Dy
> CONFIG_MEMCG_NMI_SAFETY_REQUIRES_ATOMIC=3Dy
> # CONFIG_MEMCG_V1 is not set
> CONFIG_BLK_CGROUP=3Dy
> CONFIG_CGROUP_WRITEBACK=3Dy
> CONFIG_CGROUP_SCHED=3Dy
> CONFIG_GROUP_SCHED_WEIGHT=3Dy
> CONFIG_FAIR_GROUP_SCHED=3Dy
> # CONFIG_CFS_BANDWIDTH is not set
> # CONFIG_RT_GROUP_SCHED is not set
> CONFIG_SCHED_MM_CID=3Dy
> CONFIG_CGROUP_PIDS=3Dy
> CONFIG_CGROUP_RDMA=3Dy
> CONFIG_CGROUP_DMEM=3Dy
> CONFIG_CGROUP_FREEZER=3Dy
> CONFIG_CPUSETS=3Dy
> # CONFIG_CPUSETS_V1 is not set
> CONFIG_CGROUP_DEVICE=3Dy
> CONFIG_CGROUP_CPUACCT=3Dy
> CONFIG_CGROUP_PERF=3Dy
> CONFIG_CGROUP_BPF=3Dy
> CONFIG_CGROUP_MISC=3Dy
> # CONFIG_CGROUP_DEBUG is not set
> CONFIG_SOCK_CGROUP_DATA=3Dy
> CONFIG_NAMESPACES=3Dy
> CONFIG_UTS_NS=3Dy
> CONFIG_TIME_NS=3Dy
> CONFIG_TIME_NS_VDSO=3Dy
> CONFIG_IPC_NS=3Dy
> CONFIG_USER_NS=3Dy
> # CONFIG_USER_NS_MAP_KUNIT_TEST is not set
> CONFIG_PID_NS=3Dy
> CONFIG_NET_NS=3Dy
> # CONFIG_CHECKPOINT_RESTORE is not set
> CONFIG_SCHED_AUTOGROUP=3Dy
> CONFIG_RELAY=3Dy
> CONFIG_BLK_DEV_INITRD=3Dy
> CONFIG_INITRAMFS_SOURCE=3D""
> CONFIG_RD_GZIP=3Dy
> # CONFIG_RD_BZIP2 is not set
> # CONFIG_RD_LZMA is not set
> # CONFIG_RD_XZ is not set
> # CONFIG_RD_LZO is not set
> # CONFIG_RD_LZ4 is not set
> # CONFIG_RD_ZSTD is not set
> # CONFIG_BOOT_CONFIG is not set
> CONFIG_CMDLINE_LOG_WRAP_IDEAL_LEN=3D1021
> CONFIG_INITRAMFS_PRESERVE_MTIME=3Dy
> # CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE is not set
> CONFIG_CC_OPTIMIZE_FOR_SIZE=3Dy
> CONFIG_HAVE_LD_DEAD_CODE_DATA_ELIMINATION=3Dy
> # CONFIG_LD_DEAD_CODE_DATA_ELIMINATION is not set
> CONFIG_LD_ORPHAN_WARN=3Dy
> CONFIG_LD_ORPHAN_WARN_LEVEL=3D"error"
> CONFIG_SYSCTL_EXCEPTION_TRACE=3Dy
> # CONFIG_SYSFS_SYSCALL is not set
> CONFIG_EXPERT=3Dy
> CONFIG_MULTIUSER=3Dy
> # CONFIG_SGETMASK_SYSCALL is not set
> CONFIG_FHANDLE=3Dy
> CONFIG_POSIX_TIMERS=3Dy
> CONFIG_PRINTK=3Dy
> CONFIG_PRINTK_RINGBUFFER_KUNIT_TEST=3Dm
> CONFIG_BUG=3Dy
> CONFIG_ELF_CORE=3Dy
> # CONFIG_BASE_SMALL is not set
> CONFIG_FUTEX=3Dy
> CONFIG_FUTEX_PI=3Dy
> CONFIG_FUTEX_PRIVATE_HASH=3Dy
> CONFIG_EPOLL=3Dy
> CONFIG_SIGNALFD=3Dy
> CONFIG_TIMERFD=3Dy
> CONFIG_EVENTFD=3Dy
> CONFIG_SHMEM=3Dy
> CONFIG_AIO=3Dy
> CONFIG_IO_URING=3Dy
> # CONFIG_IO_URING_MOCK_FILE is not set
> CONFIG_ADVISE_SYSCALLS=3Dy
> CONFIG_MEMBARRIER=3Dy
> CONFIG_KCMP=3Dy
> CONFIG_RSEQ=3Dy
> # CONFIG_RSEQ_STATS is not set
> # CONFIG_RSEQ_DEBUG_DEFAULT_ENABLE is not set
> CONFIG_CACHESTAT_SYSCALL=3Dy
> CONFIG_KALLSYMS=3Dy
> # CONFIG_KALLSYMS_SELFTEST is not set
> # CONFIG_KALLSYMS_ALL is not set
> CONFIG_ARCH_HAS_MEMBARRIER_CALLBACKS=3Dy
> CONFIG_ARCH_HAS_MEMBARRIER_SYNC_CORE=3Dy
> CONFIG_HAVE_PERF_EVENTS=3Dy
>=20
> #
> # Kernel Performance Events And Counters
> #
> CONFIG_PERF_EVENTS=3Dy
> # end of Kernel Performance Events And Counters
>=20
> CONFIG_SYSTEM_DATA_VERIFICATION=3Dy
> # CONFIG_PROFILING is not set
> CONFIG_TRACEPOINTS=3Dy
>=20
> #
> # Kexec and crash features
> #
> # CONFIG_KEXEC is not set
> # end of Kexec and crash features
>=20
> #
> # Live Update and Kexec HandOver
> #
> # end of Live Update and Kexec HandOver
> # end of General setup
>=20
> CONFIG_PPC32=3Dy
> # CONFIG_PPC64 is not set
>=20
> #
> # Processor support
> #
> CONFIG_PPC_BOOK3S_32=3Dy
> # CONFIG_PPC_85xx is not set
> # CONFIG_PPC_8xx is not set
> # CONFIG_44x is not set
> # CONFIG_PPC_BOOK3S_603 is not set
> CONFIG_PPC_BOOK3S_604=3Dy
> # CONFIG_POWERPC_CPU is not set
> CONFIG_G4_CPU=3Dy
> # CONFIG_TOOLCHAIN_DEFAULT_CPU is not set
> CONFIG_TARGET_CPU_BOOL=3Dy
> CONFIG_TARGET_CPU=3D"G4"
> CONFIG_PPC_BOOK3S=3Dy
> CONFIG_PPC_FPU_REGS=3Dy
> CONFIG_PPC_FPU=3Dy
> CONFIG_ALTIVEC=3Dy
> CONFIG_PPC_KUEP=3Dy
> CONFIG_PPC_KUAP=3Dy
> # CONFIG_PPC_KUAP_DEBUG is not set
> CONFIG_PPC_HAVE_PMU_SUPPORT=3Dy
> # CONFIG_PMU_SYSFS is not set
> CONFIG_PPC_PERF_CTRS=3Dy
> CONFIG_SMP=3Dy
> CONFIG_NR_CPUS=3D2
> # end of Processor support
>=20
> CONFIG_VDSO32=3Dy
> CONFIG_CPU_BIG_ENDIAN=3Dy
> CONFIG_32BIT=3Dy
> CONFIG_MMU=3Dy
> CONFIG_ARCH_MMAP_RND_BITS_MAX=3D17
> CONFIG_ARCH_MMAP_RND_BITS_MIN=3D11
> CONFIG_ARCH_MMAP_RND_COMPAT_BITS_MAX=3D17
> CONFIG_ARCH_MMAP_RND_COMPAT_BITS_MIN=3D11
> CONFIG_NR_IRQS=3D512
> CONFIG_NMI_IPI=3Dy
> CONFIG_STACKTRACE_SUPPORT=3Dy
> CONFIG_LOCKDEP_SUPPORT=3Dy
> CONFIG_GENERIC_LOCKBREAK=3Dy
> CONFIG_GENERIC_HWEIGHT=3Dy
> CONFIG_PPC=3Dy
> CONFIG_EARLY_PRINTK=3Dy
> CONFIG_PANIC_TIMEOUT=3D40
> CONFIG_SCHED_OMIT_FRAME_POINTER=3Dy
> CONFIG_ARCH_MAY_HAVE_PC_FDC=3Dy
> CONFIG_GENERIC_TBSYNC=3Dy
> CONFIG_GENERIC_BUG=3Dy
> CONFIG_GENERIC_BUG_RELATIVE_POINTERS=3Dy
> CONFIG_SYS_SUPPORTS_APM_EMULATION=3Dy
> CONFIG_ARCH_HIBERNATION_POSSIBLE=3Dy
> CONFIG_ARCH_SUSPEND_POSSIBLE=3Dy
> CONFIG_ARCH_HAS_ADD_PAGES=3Dy
> # CONFIG_PPC_PCI_OF_BUS_MAP is not set
> CONFIG_PPC_PCI_BUS_NUM_DOMAIN_DEPENDENT=3Dy
> CONFIG_ARCH_SUPPORTS_UPROBES=3Dy
> CONFIG_PGTABLE_LEVELS=3D2
> CONFIG_PPC_MSI_BITMAP=3Dy
>=20
> #
> # Platform support
> #
> # CONFIG_SCOM_DEBUGFS is not set
> # CONFIG_PPC_CHRP is not set
> # CONFIG_PPC_MPC512x is not set
> # CONFIG_PPC_MPC52xx is not set
> CONFIG_PPC_PMAC=3Dy
> CONFIG_PPC_PMAC32_PSURGE=3Dy
> # CONFIG_PPC_82xx is not set
> # CONFIG_PPC_83xx is not set
> # CONFIG_PPC_86xx is not set
> CONFIG_KVM_GUEST=3Dy
> CONFIG_EPAPR_PARAVIRT=3Dy
> CONFIG_PPC_HASH_MMU_NATIVE=3Dy
> CONFIG_PPC_OF_BOOT_TRAMPOLINE=3Dy
> CONFIG_PPC_SMP_MUXED_IPI=3Dy
> CONFIG_MPIC=3Dy
> CONFIG_MPIC_MSGR=3Dy
> CONFIG_PPC_MPC106=3Dy
>=20
> #
> # CPU Frequency scaling
> #
> CONFIG_CPU_FREQ=3Dy
> CONFIG_CPU_FREQ_GOV_ATTR_SET=3Dy
> CONFIG_CPU_FREQ_GOV_COMMON=3Dy
> # CONFIG_CPU_FREQ_STAT is not set
> # CONFIG_CPU_FREQ_DEFAULT_GOV_PERFORMANCE is not set
> # CONFIG_CPU_FREQ_DEFAULT_GOV_POWERSAVE is not set
> # CONFIG_CPU_FREQ_DEFAULT_GOV_USERSPACE is not set
> CONFIG_CPU_FREQ_DEFAULT_GOV_ONDEMAND=3Dy
> # CONFIG_CPU_FREQ_DEFAULT_GOV_CONSERVATIVE is not set
> # CONFIG_CPU_FREQ_DEFAULT_GOV_SCHEDUTIL is not set
> CONFIG_CPU_FREQ_GOV_PERFORMANCE=3Dy
> # CONFIG_CPU_FREQ_GOV_POWERSAVE is not set
> # CONFIG_CPU_FREQ_GOV_USERSPACE is not set
> CONFIG_CPU_FREQ_GOV_ONDEMAND=3Dy
> # CONFIG_CPU_FREQ_GOV_CONSERVATIVE is not set
> # CONFIG_CPU_FREQ_GOV_SCHEDUTIL is not set
>=20
> #
> # CPU frequency scaling drivers
> #
> # CONFIG_CPUFREQ_DT_PLATDEV is not set
> CONFIG_CPU_FREQ_PMAC=3Dy
> # end of CPU Frequency scaling
>=20
> #
> # CPUIdle driver
> #
>=20
> #
> # CPU Idle
> #
> # CONFIG_CPU_IDLE is not set
> # end of CPU Idle
> # end of CPUIdle driver
>=20
> CONFIG_TAU=3Dy
> # CONFIG_TAU_INT is not set
> # CONFIG_TAU_AVERAGE is not set
> # CONFIG_GEN_RTC is not set
> # end of Platform support
>=20
> #
> # Kernel options
> #
> CONFIG_HIGHMEM=3Dy
> # CONFIG_HZ_100 is not set
> # CONFIG_HZ_250 is not set
> CONFIG_HZ_300=3Dy
> # CONFIG_HZ_1000 is not set
> CONFIG_HZ=3D300
> CONFIG_SCHED_HRTICK=3Dy
> CONFIG_HOTPLUG_CPU=3Dy
> # CONFIG_PPC_QUEUED_SPINLOCKS is not set
> CONFIG_ARCH_CPU_PROBE_RELEASE=3Dy
> CONFIG_ARCH_SUPPORTS_KEXEC=3Dy
> CONFIG_ARCH_SUPPORTS_KEXEC_PURGATORY=3Dy
> CONFIG_ARCH_SUPPORTS_CRASH_DUMP=3Dy
> CONFIG_IRQ_ALL_CPUS=3Dy
> CONFIG_ARCH_FLATMEM_ENABLE=3Dy
> CONFIG_ILLEGAL_POINTER_VALUE=3D0
> CONFIG_PPC_4K_PAGES=3Dy
> CONFIG_THREAD_SHIFT=3D13
> CONFIG_DATA_SHIFT=3D22
> CONFIG_ARCH_FORCE_MAX_ORDER=3D10
> CONFIG_CMDLINE=3D""
> CONFIG_EXTRA_TARGETS=3D""
> CONFIG_ARCH_WANTS_FREEZER_CONTROL=3Dy
> # CONFIG_SUSPEND is not set
> # CONFIG_HIBERNATION is not set
> CONFIG_PM=3Dy
> # CONFIG_PM_DEBUG is not set
> CONFIG_APM_EMULATION=3Dm
> CONFIG_WQ_POWER_EFFICIENT_DEFAULT=3Dy
> CONFIG_ENERGY_MODEL=3Dy
> CONFIG_ARCH_PKEY_BITS=3D5
> # end of Kernel options
>=20
> CONFIG_ISA_DMA_API=3Dy
>=20
> #
> # Bus options
> #
> CONFIG_GENERIC_ISA_DMA=3Dy
> CONFIG_PPC_INDIRECT_PCI=3Dy
> # CONFIG_FSL_LBC is not set
> # end of Bus options
>=20
> #
> # Advanced setup
> #
> # CONFIG_ADVANCED_OPTIONS is not set
>=20
> #
> # Default settings for advanced configuration options are used
> #
> CONFIG_LOWMEM_SIZE=3D0x30000000
> CONFIG_PAGE_OFFSET=3D0xc0000000
> CONFIG_KERNEL_START=3D0xc0000000
> CONFIG_PHYSICAL_START=3D0x00000000
> CONFIG_TASK_SIZE=3D0xc0000000
> CONFIG_MODULES_SIZE=3D64
> # end of Advanced setup
>=20
> # CONFIG_VIRTUALIZATION is not set
> CONFIG_HAVE_LIVEPATCH=3Dy
> CONFIG_CPU_MITIGATIONS=3Dy
>=20
> #
> # General architecture-dependent options
> #
> CONFIG_HOTPLUG_SMT=3Dy
> CONFIG_SMT_NUM_THREADS_DYNAMIC=3Dy
> CONFIG_ARCH_SUPPORTS_SCHED_MC=3Dy
> CONFIG_SCHED_MC=3Dy
> CONFIG_GENERIC_IRQ_ENTRY=3Dy
> CONFIG_GENERIC_SYSCALL=3Dy
> CONFIG_GENERIC_ENTRY=3Dy
> # CONFIG_KPROBES is not set
> CONFIG_JUMP_LABEL=3Dy
> # CONFIG_STATIC_KEYS_SELFTEST is not set
> # CONFIG_STATIC_CALL_SELFTEST is not set
> CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS=3Dy
> CONFIG_ARCH_USE_BUILTIN_BSWAP=3Dy
> CONFIG_HAVE_IOREMAP_PROT=3Dy
> CONFIG_HAVE_KPROBES=3Dy
> CONFIG_HAVE_KRETPROBES=3Dy
> CONFIG_HAVE_OPTPROBES=3Dy
> CONFIG_HAVE_KPROBES_ON_FTRACE=3Dy
> CONFIG_HAVE_FUNCTION_ERROR_INJECTION=3Dy
> CONFIG_HAVE_NMI=3Dy
> CONFIG_TRACE_IRQFLAGS_SUPPORT=3Dy
> CONFIG_HAVE_ARCH_TRACEHOOK=3Dy
> CONFIG_GENERIC_SMP_IDLE_THREAD=3Dy
> CONFIG_GENERIC_IDLE_POLL_SETUP=3Dy
> CONFIG_ARCH_HAS_FORTIFY_SOURCE=3Dy
> CONFIG_ARCH_HAS_SET_MEMORY=3Dy
> CONFIG_ARCH_32BIT_OFF_T=3Dy
> CONFIG_HAVE_ASM_MODVERSIONS=3Dy
> CONFIG_HAVE_REGS_AND_STACK_ACCESS_API=3Dy
> CONFIG_HAVE_RSEQ=3Dy
> CONFIG_HAVE_RUST=3Dy
> CONFIG_HAVE_FUNCTION_ARG_ACCESS_API=3Dy
> CONFIG_HAVE_HW_BREAKPOINT=3Dy
> CONFIG_HAVE_PERF_REGS=3Dy
> CONFIG_HAVE_PERF_USER_STACK_DUMP=3Dy
> CONFIG_HAVE_ARCH_JUMP_LABEL=3Dy
> CONFIG_HAVE_ARCH_JUMP_LABEL_RELATIVE=3Dy
> CONFIG_MMU_GATHER_PAGE_SIZE=3Dy
> CONFIG_MMU_GATHER_MERGE_VMAS=3Dy
> CONFIG_ARCH_WANT_IRQS_OFF_ACTIVATE_MM=3Dy
> CONFIG_MMU_LAZY_TLB_REFCOUNT=3Dy
> CONFIG_ARCH_HAVE_NMI_SAFE_CMPXCHG=3Dy
> CONFIG_ARCH_WEAK_RELEASE_ACQUIRE=3Dy
> CONFIG_ARCH_WANT_IPC_PARSE_VERSION=3Dy
> CONFIG_HAVE_ARCH_SECCOMP=3Dy
> CONFIG_HAVE_ARCH_SECCOMP_FILTER=3Dy
> CONFIG_SECCOMP=3Dy
> CONFIG_SECCOMP_FILTER=3Dy
> # CONFIG_SECCOMP_CACHE_DEBUG is not set
> CONFIG_HAVE_STACKPROTECTOR=3Dy
> CONFIG_STACKPROTECTOR=3Dy
> # CONFIG_STACKPROTECTOR_STRONG is not set
> CONFIG_LTO_NONE=3Dy
> # CONFIG_AUTOFDO_CLANG is not set
> CONFIG_HAVE_CFI_ICALL_NORMALIZE_INTEGERS=3Dy
> CONFIG_HAVE_ARCH_WITHIN_STACK_FRAMES=3Dy
> CONFIG_HAVE_CONTEXT_TRACKING_USER=3Dy
> CONFIG_HAVE_VIRT_CPU_ACCOUNTING=3Dy
> CONFIG_HAVE_VIRT_CPU_ACCOUNTING_GEN=3Dy
> CONFIG_HAVE_IRQ_TIME_ACCOUNTING=3Dy
> CONFIG_HAVE_MOD_ARCH_SPECIFIC=3Dy
> CONFIG_MODULES_USE_ELF_RELA=3Dy
> CONFIG_ARCH_WANTS_MODULES_DATA_IN_VMALLOC=3Dy
> CONFIG_HAVE_SOFTIRQ_ON_OWN_STACK=3Dy
> CONFIG_SOFTIRQ_ON_OWN_STACK=3Dy
> CONFIG_ARCH_HAS_ELF_RANDOMIZE=3Dy
> CONFIG_HAVE_ARCH_MMAP_RND_BITS=3Dy
> CONFIG_ARCH_MMAP_RND_BITS=3D11
> CONFIG_HAVE_PAGE_SIZE_4KB=3Dy
> CONFIG_PAGE_SIZE_4KB=3Dy
> CONFIG_PAGE_SIZE_LESS_THAN_64KB=3Dy
> CONFIG_PAGE_SIZE_LESS_THAN_256KB=3Dy
> CONFIG_PAGE_SHIFT=3D12
> CONFIG_ARCH_WANT_DEFAULT_TOPDOWN_MMAP_LAYOUT=3Dy
> CONFIG_HAVE_OBJTOOL=3Dy
> CONFIG_HAVE_RELIABLE_STACKTRACE=3Dy
> CONFIG_HAVE_ARCH_NVRAM_OPS=3Dy
> CONFIG_CLONE_BACKWARDS=3Dy
> CONFIG_OLD_SIGSUSPEND=3Dy
> CONFIG_OLD_SIGACTION=3Dy
> CONFIG_COMPAT_32BIT_TIME=3Dy
> CONFIG_HAVE_ARCH_VMAP_STACK=3Dy
> # CONFIG_VMAP_STACK is not set
> CONFIG_HAVE_ARCH_RANDOMIZE_KSTACK_OFFSET=3Dy
> CONFIG_RANDOMIZE_KSTACK_OFFSET=3Dy
> CONFIG_RANDOMIZE_KSTACK_OFFSET_DEFAULT=3Dy
> CONFIG_ARCH_OPTIONAL_KERNEL_RWX=3Dy
> CONFIG_ARCH_OPTIONAL_KERNEL_RWX_DEFAULT=3Dy
> CONFIG_ARCH_HAS_STRICT_KERNEL_RWX=3Dy
> CONFIG_STRICT_KERNEL_RWX=3Dy
> CONFIG_ARCH_HAS_STRICT_MODULE_RWX=3Dy
> # CONFIG_STRICT_MODULE_RWX is not set
> CONFIG_ARCH_HAS_PHYS_TO_DMA=3Dy
> # CONFIG_LOCK_EVENT_COUNTS is not set
> CONFIG_ARCH_HAS_VDSO_ARCH_DATA=3Dy
> CONFIG_HAVE_STATIC_CALL=3Dy
> CONFIG_HAVE_STATIC_CALL_INLINE=3Dy
> CONFIG_ARCH_WANT_LD_ORPHAN_WARN=3Dy
> CONFIG_ARCH_SUPPORTS_DEBUG_PAGEALLOC=3Dy
> CONFIG_ARCH_SUPPORTS_PAGE_TABLE_CHECK=3Dy
> CONFIG_ARCH_SPLIT_ARG64=3Dy
>=20
> #
> # GCOV-based kernel profiling
> #
> # CONFIG_GCOV_KERNEL is not set
> CONFIG_ARCH_HAS_GCOV_PROFILE_ALL=3Dy
> # end of GCOV-based kernel profiling
>=20
> CONFIG_HAVE_GCC_PLUGINS=3Dy
> CONFIG_FUNCTION_ALIGNMENT_4B=3Dy
> CONFIG_FUNCTION_ALIGNMENT=3D4
> CONFIG_CC_HAS_SANE_FUNCTION_ALIGNMENT=3Dy
> # end of General architecture-dependent options
>=20
> CONFIG_RT_MUTEXES=3Dy
> CONFIG_MODULES=3Dy
> # CONFIG_MODULE_DEBUG is not set
> # CONFIG_MODULE_FORCE_LOAD is not set
> CONFIG_MODULE_UNLOAD=3Dy
> CONFIG_MODULE_FORCE_UNLOAD=3Dy
> # CONFIG_MODULE_UNLOAD_TAINT_TRACKING is not set
> # CONFIG_MODVERSIONS is not set
> # CONFIG_MODULE_SRCVERSION_ALL is not set
> # CONFIG_MODULE_SIG is not set
> # CONFIG_MODULE_COMPRESS is not set
> # CONFIG_MODULE_ALLOW_MISSING_NAMESPACE_IMPORTS is not set
> CONFIG_MODPROBE_PATH=3D"/sbin/modprobe"
> # CONFIG_TRIM_UNUSED_KSYMS is not set
> CONFIG_MODULES_TREE_LOOKUP=3Dy
> CONFIG_BLOCK=3Dy
> CONFIG_BLOCK_LEGACY_AUTOLOAD=3Dy
> CONFIG_BLK_CGROUP_PUNT_BIO=3Dy
> CONFIG_BLK_DEV_BSG_COMMON=3Dy
> CONFIG_BLK_DEV_BSGLIB=3Dy
> # CONFIG_BLK_DEV_INTEGRITY is not set
> CONFIG_BLK_DEV_WRITE_MOUNTED=3Dy
> # CONFIG_BLK_DEV_ZONED is not set
> # CONFIG_BLK_DEV_THROTTLING is not set
> CONFIG_BLK_WBT=3Dy
> CONFIG_BLK_WBT_MQ=3Dy
> # CONFIG_BLK_CGROUP_IOLATENCY is not set
> # CONFIG_BLK_CGROUP_IOCOST is not set
> # CONFIG_BLK_CGROUP_IOPRIO is not set
> CONFIG_BLK_DEBUG_FS=3Dy
> # CONFIG_BLK_SED_OPAL is not set
> # CONFIG_BLK_INLINE_ENCRYPTION is not set
>=20
> #
> # Partition Types
> #
> CONFIG_PARTITION_ADVANCED=3Dy
> # CONFIG_ACORN_PARTITION is not set
> # CONFIG_AIX_PARTITION is not set
> # CONFIG_OSF_PARTITION is not set
> CONFIG_AMIGA_PARTITION=3Dy
> # CONFIG_ATARI_PARTITION is not set
> CONFIG_MAC_PARTITION=3Dy
> CONFIG_MSDOS_PARTITION=3Dy
> CONFIG_BSD_DISKLABEL=3Dy
> # CONFIG_MINIX_SUBPARTITION is not set
> # CONFIG_SOLARIS_X86_PARTITION is not set
> # CONFIG_UNIXWARE_DISKLABEL is not set
> CONFIG_LDM_PARTITION=3Dy
> # CONFIG_LDM_DEBUG is not set
> # CONFIG_SGI_PARTITION is not set
> # CONFIG_ULTRIX_PARTITION is not set
> # CONFIG_SUN_PARTITION is not set
> # CONFIG_KARMA_PARTITION is not set
> CONFIG_EFI_PARTITION=3Dy
> # CONFIG_SYSV68_PARTITION is not set
> # CONFIG_CMDLINE_PARTITION is not set
> # CONFIG_OF_PARTITION is not set
> # end of Partition Types
>=20
> CONFIG_BLK_PM=3Dy
> CONFIG_BLOCK_HOLDER_DEPRECATED=3Dy
> CONFIG_BLK_MQ_STACKING=3Dy
> # CONFIG_BLK_ERROR_INJECTION is not set
>=20
> #
> # IO Schedulers
> #
> CONFIG_MQ_IOSCHED_DEADLINE=3Dy
> # CONFIG_MQ_IOSCHED_KYBER is not set
> # CONFIG_IOSCHED_BFQ is not set
> # end of IO Schedulers
>=20
> CONFIG_PADATA=3Dy
> CONFIG_ASN1=3Dy
> CONFIG_UNINLINE_SPIN_UNLOCK=3Dy
> CONFIG_ARCH_SUPPORTS_ATOMIC_RMW=3Dy
> CONFIG_MUTEX_SPIN_ON_OWNER=3Dy
> CONFIG_RWSEM_SPIN_ON_OWNER=3Dy
> CONFIG_LOCK_SPIN_ON_OWNER=3Dy
> CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE=3Dy
> CONFIG_ARCH_HAS_SYSCALL_WRAPPER=3Dy
> CONFIG_FREEZER=3Dy
>=20
> #
> # Executable file formats
> #
> CONFIG_BINFMT_ELF=3Dy
> CONFIG_ELFCORE=3Dy
> CONFIG_CORE_DUMP_DEFAULT_ELF_HEADERS=3Dy
> CONFIG_BINFMT_SCRIPT=3Dy
> CONFIG_BINFMT_MISC=3Dy
> CONFIG_COREDUMP=3Dy
> # end of Executable file formats
>=20
> #
> # Memory Management options
> #
> CONFIG_SWAP=3Dy
> CONFIG_ZSWAP=3Dy
> CONFIG_ZSWAP_DEFAULT_ON=3Dy
> CONFIG_ZSWAP_SHRINKER_DEFAULT_ON=3Dy
> # CONFIG_ZSWAP_COMPRESSOR_DEFAULT_DEFLATE is not set
> # CONFIG_ZSWAP_COMPRESSOR_DEFAULT_LZO is not set
> # CONFIG_ZSWAP_COMPRESSOR_DEFAULT_842 is not set
> # CONFIG_ZSWAP_COMPRESSOR_DEFAULT_LZ4 is not set
> # CONFIG_ZSWAP_COMPRESSOR_DEFAULT_LZ4HC is not set
> CONFIG_ZSWAP_COMPRESSOR_DEFAULT_ZSTD=3Dy
> CONFIG_ZSWAP_COMPRESSOR_DEFAULT=3D"zstd"
> CONFIG_ZSMALLOC=3Dy
>=20
> #
> # Zsmalloc allocator options
> #
>=20
> #
> # Zsmalloc is a common backend allocator for zswap & zram
> #
> # CONFIG_ZSMALLOC_STAT is not set
> CONFIG_ZSMALLOC_CHAIN_SIZE=3D8
> # end of Zsmalloc allocator options
>=20
> #
> # Slab allocator options
> #
> CONFIG_SLUB=3Dy
> CONFIG_KVFREE_RCU_BATCHED=3Dy
> # CONFIG_SLUB_TINY is not set
> CONFIG_SLAB_MERGE_DEFAULT=3Dy
> CONFIG_SLAB_FREELIST_RANDOM=3Dy
> CONFIG_SLAB_FREELIST_HARDENED=3Dy
> # CONFIG_SLAB_BUCKETS is not set
> # CONFIG_SLUB_STATS is not set
> # CONFIG_KMALLOC_PARTITION_CACHES is not set
> # end of Slab allocator options
>=20
> CONFIG_SHUFFLE_PAGE_ALLOCATOR=3Dy
> # CONFIG_COMPAT_BRK is not set
> CONFIG_FLATMEM=3Dy
> CONFIG_HAVE_GUP_FAST=3Dy
> CONFIG_ARCH_KEEP_MEMBLOCK=3Dy
> CONFIG_EXCLUSIVE_SYSTEM_RAM=3Dy
> CONFIG_ARCH_ENABLE_MEMORY_HOTPLUG=3Dy
> CONFIG_COMPACTION=3Dy
> CONFIG_COMPACT_UNEVICTABLE_DEFAULT=3D1
> CONFIG_PAGE_REPORTING=3Dy
> CONFIG_MIGRATION=3Dy
> CONFIG_PCP_BATCH_SCALE_MAX=3D5
> CONFIG_MMU_NOTIFIER=3Dy
> CONFIG_KSM=3Dy
> CONFIG_DEFAULT_MMAP_MIN_ADDR=3D16384
> CONFIG_PAGE_MAPCOUNT=3Dy
> # CONFIG_CMA is not set
> CONFIG_PAGE_BLOCK_MAX_ORDER=3D10
> CONFIG_GENERIC_EARLY_IOREMAP=3Dy
> # CONFIG_IDLE_PAGE_TRACKING is not set
> CONFIG_ARCH_HAS_CURRENT_STACK_POINTER=3Dy
> CONFIG_ZONE_DMA=3Dy
> CONFIG_VM_EVENT_COUNTERS=3Dy
> # CONFIG_PERCPU_STATS is not set
> # CONFIG_GUP_TEST is not set
> # CONFIG_DMAPOOL_TEST is not set
> CONFIG_ARCH_HAS_PTE_SPECIAL=3Dy
> CONFIG_KMAP_LOCAL=3Dy
> CONFIG_MEMFD_CREATE=3Dy
> # CONFIG_ANON_VMA_NAME is not set
> CONFIG_USERFAULTFD=3Dy
> CONFIG_LRU_GEN=3Dy
> CONFIG_LRU_GEN_ENABLED=3Dy
> # CONFIG_LRU_GEN_STATS is not set
> CONFIG_LOCK_MM_AND_FIND_VMA=3Dy
> CONFIG_EXECMEM=3Dy
> CONFIG_HAVE_ARCH_TLB_REMOVE_TABLE=3Dy
> CONFIG_ARCH_HAS_CHECK_WX=3Dy
> CONFIG_CHECK_WX=3Dy
> CONFIG_ARCH_HAS_PTDUMP=3Dy
> CONFIG_PTDUMP=3Dy
>=20
> #
> # Data Access Monitoring
> #
> # CONFIG_DAMON is not set
> # end of Data Access Monitoring
> # end of Memory Management options
>=20
> CONFIG_NET=3Dy
> CONFIG_NET_INGRESS=3Dy
> CONFIG_NET_EGRESS=3Dy
> CONFIG_NET_XGRESS=3Dy
> CONFIG_SKB_DECRYPTED=3Dy
> CONFIG_SKB_EXTENSIONS=3Dy
> CONFIG_NET_DEVMEM=3Dy
> CONFIG_NET_CRC32C=3Dy
>=20
> #
> # Networking options
> #
> CONFIG_PACKET=3Dm
> CONFIG_PACKET_DIAG=3Dm
> # CONFIG_INET_PSP is not set
> CONFIG_UNIX=3Dy
> CONFIG_AF_UNIX_OOB=3Dy
> CONFIG_UNIX_DIAG=3Dm
> CONFIG_TLS=3Dm
> CONFIG_TLS_DEVICE=3Dy
> CONFIG_XFRM=3Dy
> CONFIG_XFRM_ALGO=3Dm
> CONFIG_XFRM_USER=3Dm
> # CONFIG_XFRM_INTERFACE is not set
> # CONFIG_XFRM_SUB_POLICY is not set
> # CONFIG_XFRM_MIGRATE is not set
> # CONFIG_XFRM_STATISTICS is not set
> CONFIG_XFRM_AH=3Dm
> CONFIG_XFRM_ESP=3Dm
> CONFIG_XFRM_IPCOMP=3Dm
> CONFIG_NET_KEY=3Dm
> # CONFIG_NET_KEY_MIGRATE is not set
> # CONFIG_XFRM_IPTFS is not set
> # CONFIG_DIBS is not set
> # CONFIG_XDP_SOCKETS is not set
> # CONFIG_NET_HANDSHAKE_KUNIT_TEST is not set
> CONFIG_INET=3Dy
> # CONFIG_IP_MULTICAST is not set
> # CONFIG_IP_ADVANCED_ROUTER is not set
> # CONFIG_IP_PNP is not set
> # CONFIG_NET_IPIP is not set
> # CONFIG_NET_IPGRE_DEMUX is not set
> CONFIG_NET_IP_TUNNEL=3Dm
> CONFIG_SYN_COOKIES=3Dy
> # CONFIG_NET_IPVTI is not set
> CONFIG_NET_UDP_TUNNEL=3Dm
> # CONFIG_NET_FOU is not set
> CONFIG_INET_AH=3Dm
> CONFIG_INET_ESP=3Dm
> # CONFIG_INET_ESP_OFFLOAD is not set
> # CONFIG_INET_ESPINTCP is not set
> CONFIG_INET_IPCOMP=3Dm
> CONFIG_INET_TABLE_PERTURB_ORDER=3D16
> CONFIG_INET_XFRM_TUNNEL=3Dm
> CONFIG_INET_TUNNEL=3Dm
> # CONFIG_INET_DIAG is not set
> CONFIG_TCP_CONG_ADVANCED=3Dy
> # CONFIG_TCP_CONG_BIC is not set
> # CONFIG_TCP_CONG_CUBIC is not set
> CONFIG_TCP_CONG_WESTWOOD=3Dy
> # CONFIG_TCP_CONG_HTCP is not set
> # CONFIG_TCP_CONG_HSTCP is not set
> # CONFIG_TCP_CONG_HYBLA is not set
> # CONFIG_TCP_CONG_VEGAS is not set
> # CONFIG_TCP_CONG_NV is not set
> # CONFIG_TCP_CONG_SCALABLE is not set
> # CONFIG_TCP_CONG_LP is not set
> # CONFIG_TCP_CONG_VENO is not set
> # CONFIG_TCP_CONG_YEAH is not set
> # CONFIG_TCP_CONG_ILLINOIS is not set
> # CONFIG_TCP_CONG_DCTCP is not set
> # CONFIG_TCP_CONG_CDG is not set
> # CONFIG_TCP_CONG_ROCCET is not set
> # CONFIG_TCP_CONG_BBR is not set
> CONFIG_DEFAULT_WESTWOOD=3Dy
> # CONFIG_DEFAULT_RENO is not set
> CONFIG_DEFAULT_TCP_CONG=3D"westwood"
> # CONFIG_TCP_MD5SIG is not set
> CONFIG_IPV6=3Dy
> # CONFIG_IPV6_ROUTER_PREF is not set
> # CONFIG_IPV6_OPTIMISTIC_DAD is not set
> CONFIG_INET6_AH=3Dm
> CONFIG_INET6_ESP=3Dm
> # CONFIG_INET6_ESP_OFFLOAD is not set
> # CONFIG_INET6_ESPINTCP is not set
> CONFIG_INET6_IPCOMP=3Dm
> # CONFIG_IPV6_MIP6 is not set
> CONFIG_INET6_XFRM_TUNNEL=3Dm
> CONFIG_INET6_TUNNEL=3Dm
> # CONFIG_IPV6_VTI is not set
> # CONFIG_IPV6_SIT is not set
> # CONFIG_IPV6_TUNNEL is not set
> # CONFIG_IPV6_MULTIPLE_TABLES is not set
> # CONFIG_IPV6_MROUTE is not set
> # CONFIG_IPV6_SEG6_LWTUNNEL is not set
> # CONFIG_IPV6_SEG6_HMAC is not set
> # CONFIG_IPV6_RPL_LWTUNNEL is not set
> # CONFIG_IPV6_IOAM6_LWTUNNEL is not set
> # CONFIG_NETLABEL is not set
> # CONFIG_MPTCP is not set
> # CONFIG_NETWORK_SECMARK is not set
> # CONFIG_NETWORK_PHY_TIMESTAMPING is not set
> # CONFIG_NETFILTER is not set
> CONFIG_IP_SCTP=3Dm
> # CONFIG_SCTP_DBG_OBJCNT is not set
> CONFIG_SCTP_DEFAULT_COOKIE_HMAC_SHA256=3Dy
> # CONFIG_SCTP_DEFAULT_COOKIE_HMAC_NONE is not set
> # CONFIG_RDS is not set
> # CONFIG_TIPC is not set
> # CONFIG_ATM is not set
> # CONFIG_L2TP is not set
> CONFIG_STP=3Dm
> CONFIG_BRIDGE=3Dm
> CONFIG_BRIDGE_IGMP_SNOOPING=3Dy
> # CONFIG_BRIDGE_MRP is not set
> # CONFIG_BRIDGE_CFM is not set
> # CONFIG_NET_DSA is not set
> # CONFIG_VLAN_8021Q is not set
> CONFIG_LLC=3Dm
> # CONFIG_X25 is not set
> # CONFIG_LAPB is not set
> # CONFIG_PHONET is not set
> # CONFIG_6LOWPAN is not set
> # CONFIG_IEEE802154 is not set
> CONFIG_NET_SCHED=3Dy
>=20
> #
> # Queueing/Scheduling
> #
> # CONFIG_NET_SCH_HTB is not set
> # CONFIG_NET_SCH_HFSC is not set
> # CONFIG_NET_SCH_PRIO is not set
> # CONFIG_NET_SCH_MULTIQ is not set
> # CONFIG_NET_SCH_RED is not set
> # CONFIG_NET_SCH_SFB is not set
> # CONFIG_NET_SCH_SFQ is not set
> # CONFIG_NET_SCH_TEQL is not set
> # CONFIG_NET_SCH_TBF is not set
> # CONFIG_NET_SCH_CBS is not set
> # CONFIG_NET_SCH_ETF is not set
> # CONFIG_NET_SCH_TAPRIO is not set
> # CONFIG_NET_SCH_GRED is not set
> # CONFIG_NET_SCH_NETEM is not set
> # CONFIG_NET_SCH_DRR is not set
> # CONFIG_NET_SCH_MQPRIO is not set
> # CONFIG_NET_SCH_SKBPRIO is not set
> # CONFIG_NET_SCH_CHOKE is not set
> # CONFIG_NET_SCH_QFQ is not set
> # CONFIG_NET_SCH_CODEL is not set
> CONFIG_NET_SCH_FQ_CODEL=3Dy
> # CONFIG_NET_SCH_CAKE is not set
> # CONFIG_NET_SCH_FQ is not set
> # CONFIG_NET_SCH_HHF is not set
> # CONFIG_NET_SCH_PIE is not set
> # CONFIG_NET_SCH_PLUG is not set
> # CONFIG_NET_SCH_ETS is not set
> # CONFIG_NET_SCH_DUALPI2 is not set
> CONFIG_NET_SCH_DEFAULT=3Dy
> CONFIG_DEFAULT_FQ_CODEL=3Dy
> # CONFIG_DEFAULT_PFIFO_FAST is not set
> CONFIG_DEFAULT_NET_SCH=3D"fq_codel"
>=20
> #
> # Classification
> #
> # CONFIG_NET_CLS_BASIC is not set
> # CONFIG_NET_CLS_ROUTE4 is not set
> # CONFIG_NET_CLS_FW is not set
> # CONFIG_NET_CLS_U32 is not set
> # CONFIG_NET_CLS_FLOW is not set
> # CONFIG_NET_CLS_CGROUP is not set
> # CONFIG_NET_CLS_BPF is not set
> # CONFIG_NET_CLS_FLOWER is not set
> # CONFIG_NET_CLS_MATCHALL is not set
> # CONFIG_NET_EMATCH is not set
> # CONFIG_NET_CLS_ACT is not set
> CONFIG_NET_SCH_FIFO=3Dy
> # CONFIG_DCB is not set
> CONFIG_DNS_RESOLVER=3Dm
> # CONFIG_BATMAN_ADV is not set
> # CONFIG_OPENVSWITCH is not set
> CONFIG_VSOCKETS=3Dm
> CONFIG_VSOCKETS_DIAG=3Dm
> # CONFIG_VSOCKETS_LOOPBACK is not set
> # CONFIG_VIRTIO_VSOCKETS is not set
> # CONFIG_NETLINK_DIAG is not set
> # CONFIG_MPLS is not set
> # CONFIG_NET_NSH is not set
> # CONFIG_HSR is not set
> # CONFIG_NET_SWITCHDEV is not set
> # CONFIG_NET_L3_MASTER_DEV is not set
> # CONFIG_QRTR is not set
> # CONFIG_NET_NCSI is not set
> CONFIG_PCPU_DEV_REFCNT=3Dy
> CONFIG_MAX_SKB_FRAGS=3D17
> CONFIG_RPS=3Dy
> CONFIG_RFS_ACCEL=3Dy
> CONFIG_SOCK_RX_QUEUE_MAPPING=3Dy
> CONFIG_XPS=3Dy
> # CONFIG_CGROUP_NET_PRIO is not set
> CONFIG_CGROUP_NET_CLASSID=3Dy
> CONFIG_NET_RX_BUSY_POLL=3Dy
> CONFIG_BQL=3Dy
> CONFIG_BPF_STREAM_PARSER=3Dy
> CONFIG_NET_FLOW_LIMIT=3Dy
>=20
> #
> # Network testing
> #
> # CONFIG_NET_PKTGEN is not set
> # CONFIG_NET_DROP_MONITOR is not set
> # end of Network testing
> # end of Networking options
>=20
> # CONFIG_CAN is not set
> CONFIG_BT=3Dm
> CONFIG_BT_BREDR=3Dy
> CONFIG_BT_RFCOMM=3Dm
> CONFIG_BT_RFCOMM_TTY=3Dy
> CONFIG_BT_BNEP=3Dm
> CONFIG_BT_BNEP_MC_FILTER=3Dy
> CONFIG_BT_BNEP_PROTO_FILTER=3Dy
> CONFIG_BT_HIDP=3Dm
> CONFIG_BT_LE=3Dy
> CONFIG_BT_LE_L2CAP_ECRED=3Dy
> CONFIG_BT_LEDS=3Dy
> CONFIG_BT_MSFTEXT=3Dy
> CONFIG_BT_AOSPEXT=3Dy
> CONFIG_BT_DEBUGFS=3Dy
> # CONFIG_BT_SELFTEST is not set
> CONFIG_BT_FEATURE_DEBUG=3Dy
>=20
> #
> # Bluetooth device drivers
> #
> CONFIG_BT_INTEL=3Dm
> CONFIG_BT_BCM=3Dm
> CONFIG_BT_RTL=3Dm
> CONFIG_BT_MTK=3Dm
> CONFIG_BT_HCIBTUSB=3Dm
> CONFIG_BT_HCIBTUSB_AUTOSUSPEND=3Dy
> CONFIG_BT_HCIBTUSB_POLL_SYNC=3Dy
> CONFIG_BT_HCIBTUSB_BCM=3Dy
> CONFIG_BT_HCIBTUSB_MTK=3Dy
> CONFIG_BT_HCIBTUSB_RTL=3Dy
> # CONFIG_BT_HCIBTUSB_QCOM is not set
> CONFIG_BT_HCIUART=3Dm
> CONFIG_BT_HCIUART_H4=3Dy
> CONFIG_BT_HCIUART_BCSP=3Dy
> CONFIG_BT_HCIUART_ATH3K=3Dy
> CONFIG_BT_HCIUART_AG6XX=3Dy
> CONFIG_BT_HCIBCM203X=3Dm
> # CONFIG_BT_HCIBCM4377 is not set
> # CONFIG_BT_HCIBPA10X is not set
> CONFIG_BT_HCIBFUSB=3Dm
> # CONFIG_BT_HCIVHCI is not set
> CONFIG_BT_MRVL=3Dm
> CONFIG_BT_ATH3K=3Dm
> # CONFIG_BT_VIRTIO is not set
> # end of Bluetooth device drivers
>=20
> # CONFIG_AF_RXRPC is not set
> # CONFIG_AF_KCM is not set
> CONFIG_STREAM_PARSER=3Dy
> # CONFIG_MCTP is not set
> CONFIG_WIRELESS=3Dy
> CONFIG_CFG80211=3Dm
> # CONFIG_NL80211_TESTMODE is not set
> # CONFIG_CFG80211_DEVELOPER_WARNINGS is not set
> # CONFIG_CFG80211_CERTIFICATION_ONUS is not set
> CONFIG_CFG80211_REQUIRE_SIGNED_REGDB=3Dy
> CONFIG_CFG80211_USE_KERNEL_REGDB_KEYS=3Dy
> CONFIG_CFG80211_DEFAULT_PS=3Dy
> # CONFIG_CFG80211_DEBUGFS is not set
> CONFIG_CFG80211_CRDA_SUPPORT=3Dy
> # CONFIG_CFG80211_WEXT is not set
> CONFIG_CFG80211_KUNIT_TEST=3Dm
> CONFIG_MAC80211=3Dm
> CONFIG_MAC80211_HAS_RC=3Dy
> CONFIG_MAC80211_RC_MINSTREL=3Dy
> CONFIG_MAC80211_RC_DEFAULT_MINSTREL=3Dy
> CONFIG_MAC80211_RC_DEFAULT=3D"minstrel_ht"
> CONFIG_MAC80211_KUNIT_TEST=3Dm
> # CONFIG_MAC80211_MESH is not set
> CONFIG_MAC80211_LEDS=3Dy
> # CONFIG_MAC80211_MESSAGE_TRACING is not set
> # CONFIG_MAC80211_DEBUG_MENU is not set
> CONFIG_MAC80211_STA_HASH_MAX_SIZE=3D0
> CONFIG_RFKILL=3Dm
> CONFIG_RFKILL_LEDS=3Dy
> # CONFIG_RFKILL_INPUT is not set
> CONFIG_NET_9P=3Dy
> CONFIG_NET_9P_FD=3Dy
> CONFIG_NET_9P_VIRTIO=3Dy
> CONFIG_NET_9P_VSOCK=3Dy
> # CONFIG_NET_9P_DEBUG is not set
> # CONFIG_CEPH_LIB is not set
> # CONFIG_NFC is not set
> # CONFIG_PSAMPLE is not set
> # CONFIG_NET_IFE is not set
> # CONFIG_LWTUNNEL is not set
> CONFIG_DST_CACHE=3Dy
> CONFIG_GRO_CELLS=3Dy
> CONFIG_SOCK_VALIDATE_XMIT=3Dy
> CONFIG_NET_SOCK_MSG=3Dy
> CONFIG_PAGE_POOL=3Dy
> # CONFIG_PAGE_POOL_STATS is not set
> CONFIG_FAILOVER=3Dm
> CONFIG_ETHTOOL_NETLINK=3Dy
> CONFIG_NETDEV_ADDR_LIST_TEST=3Dm
> CONFIG_NET_TEST=3Dm
>=20
> #
> # Device Drivers
> #
> CONFIG_HAVE_PCI=3Dy
> CONFIG_FORCE_PCI=3Dy
> CONFIG_GENERIC_PCI_IOMAP=3Dy
> CONFIG_PCI=3Dy
> CONFIG_PCI_DOMAINS=3Dy
> CONFIG_PCI_SYSCALL=3Dy
> # CONFIG_PCIEPORTBUS is not set
> # CONFIG_PCIEASPM is not set
> # CONFIG_PCIE_PTM is not set
> CONFIG_PCI_MSI=3Dy
> CONFIG_PCI_MSI_ARCH_FALLBACKS=3Dy
> CONFIG_PCI_QUIRKS=3Dy
> # CONFIG_PCI_DEBUG is not set
> # CONFIG_PCI_STUB is not set
> # CONFIG_PCI_TSM is not set
> # CONFIG_PCI_DOE is not set
> # CONFIG_PCI_IOV is not set
> # CONFIG_PCI_NPEM is not set
> # CONFIG_PCI_PRI is not set
> # CONFIG_PCI_PASID is not set
> # CONFIG_PCIE_TPH is not set
> CONFIG_PCI_DYNAMIC_OF_NODES=3Dy
> CONFIG_VGA_ARB=3Dy
> CONFIG_VGA_ARB_MAX_GPUS=3D4
> # CONFIG_HOTPLUG_PCI is not set
>=20
> #
> # PCI controller drivers
> #
> # CONFIG_PCI_FTPCI100 is not set
> # CONFIG_PCI_HOST_GENERIC is not set
> # CONFIG_PCIE_XILINX is not set
>=20
> #
> # Cadence-based PCIe controllers
> #
> # CONFIG_PCIE_CADENCE_PLAT_HOST is not set
> # end of Cadence-based PCIe controllers
>=20
> #
> # DesignWare-based PCIe controllers
> #
> # CONFIG_PCI_MESON is not set
> # CONFIG_PCIE_DW_PLAT_HOST is not set
> # end of DesignWare-based PCIe controllers
>=20
> #
> # Mobiveil-based PCIe controllers
> #
> # end of Mobiveil-based PCIe controllers
>=20
> #
> # PLDA-based PCIe controllers
> #
> # CONFIG_PCIE_MICROCHIP_HOST is not set
> # end of PLDA-based PCIe controllers
> # end of PCI controller drivers
>=20
> #
> # PCI Endpoint
> #
> # CONFIG_PCI_ENDPOINT is not set
> # end of PCI Endpoint
>=20
> #
> # PCI switch controller drivers
> #
> # CONFIG_PCI_SW_SWITCHTEC is not set
> # end of PCI switch controller drivers
>=20
> # CONFIG_PCI_PWRCTRL_GENERIC is not set
> # CONFIG_PCI_PWRCTRL_TC9563 is not set
> # CONFIG_CXL_BUS is not set
> CONFIG_PCCARD=3Dm
> CONFIG_PCMCIA=3Dm
> # CONFIG_PCMCIA_LOAD_CIS is not set
> CONFIG_CARDBUS=3Dy
>=20
> #
> # PC-card bridges
> #
> CONFIG_YENTA=3Dm
> # CONFIG_YENTA_O2 is not set
> # CONFIG_YENTA_RICOH is not set
> # CONFIG_YENTA_TI is not set
> # CONFIG_YENTA_TOSHIBA is not set
> # CONFIG_PD6729 is not set
> CONFIG_PCCARD_NONSTATIC=3Dy
> # CONFIG_RAPIDIO is not set
> # CONFIG_PC104 is not set
>=20
> #
> # Generic Driver Options
> #
> # CONFIG_UEVENT_HELPER is not set
> CONFIG_DEVTMPFS=3Dy
> CONFIG_DEVTMPFS_MOUNT=3Dy
> CONFIG_DEVTMPFS_SAFE=3Dy
> CONFIG_DRIVER_DEFERRED_PROBE_TIMEOUT=3D10
> CONFIG_STANDALONE=3Dy
> CONFIG_PREVENT_FIRMWARE_BUILD=3Dy
>=20
> #
> # Firmware loader
> #
> CONFIG_FW_LOADER=3Dy
> CONFIG_EXTRA_FIRMWARE=3D""
> # CONFIG_FW_LOADER_USER_HELPER is not set
> CONFIG_FW_LOADER_COMPRESS=3Dy
> # CONFIG_FW_LOADER_COMPRESS_XZ is not set
> CONFIG_FW_LOADER_COMPRESS_ZSTD=3Dy
> # CONFIG_FW_UPLOAD is not set
> # end of Firmware loader
>=20
> CONFIG_ALLOW_DEV_COREDUMP=3Dy
> # CONFIG_DEBUG_DRIVER is not set
> # CONFIG_DEBUG_DEVRES is not set
> # CONFIG_DEBUG_TEST_DRIVER_REMOVE is not set
> CONFIG_PM_RUNTIME_KUNIT_TEST=3Dm
> # CONFIG_TEST_ASYNC_DRIVER_PROBE is not set
> CONFIG_DM_KUNIT_TEST=3Dm
> CONFIG_DRIVER_PE_KUNIT_TEST=3Dm
> CONFIG_DRIVER_SWNODE_KUNIT_TEST=3Dm
> CONFIG_GENERIC_CPU_AUTOPROBE=3Dy
> CONFIG_REGMAP=3Dy
> # CONFIG_REGMAP_KUNIT is not set
> # CONFIG_REGMAP_BUILD is not set
> CONFIG_DMA_SHARED_BUFFER=3Dy
> # CONFIG_FW_DEVLINK_SYNC_STATE_TIMEOUT is not set
> # end of Generic Driver Options
>=20
> #
> # Bus devices
> #
> # CONFIG_MHI_BUS is not set
> # CONFIG_MHI_BUS_EP is not set
> # end of Bus devices
>=20
> CONFIG_CONNECTOR=3Dm
>=20
> #
> # Firmware Drivers
> #
>=20
> #
> # ARM System Control and Management Interface Protocol
> #
> # end of ARM System Control and Management Interface Protocol
>=20
> CONFIG_FIRMWARE_MEMMAP=3Dy
> CONFIG_FW_CFG_SYSFS=3Dm
> # CONFIG_FW_CFG_SYSFS_CMDLINE is not set
> # CONFIG_COREBOOT_FIRMWARE is not set
>=20
> #
> # Qualcomm firmware drivers
> #
> # end of Qualcomm firmware drivers
>=20
> #
> # Tegra firmware driver
> #
> # end of Tegra firmware driver
> # end of Firmware Drivers
>=20
> # CONFIG_FWCTL is not set
> # CONFIG_GNSS is not set
> # CONFIG_MTD is not set
> CONFIG_DTC=3Dy
> CONFIG_OF=3Dy
> # CONFIG_OF_UNITTEST is not set
> CONFIG_OF_KUNIT_TEST=3Dm
> CONFIG_OF_FLATTREE=3Dy
> CONFIG_OF_EARLY_FLATTREE=3Dy
> CONFIG_OF_KOBJ=3Dy
> CONFIG_OF_DYNAMIC=3Dy
> CONFIG_OF_ADDRESS=3Dy
> CONFIG_OF_IRQ=3Dy
> CONFIG_OF_RESERVED_MEM=3Dy
> CONFIG_OF_RESOLVE=3Dy
> CONFIG_OF_OVERLAY=3Dy
> CONFIG_OF_OVERLAY_KUNIT_TEST=3Dm
> CONFIG_ARCH_MIGHT_HAVE_PC_PARPORT=3Dy
> # CONFIG_PARPORT is not set
> CONFIG_BLK_DEV=3Dy
> # CONFIG_BLK_DEV_NULL_BLK is not set
> # CONFIG_BLK_DEV_FD is not set
> # CONFIG_MAC_FLOPPY is not set
> CONFIG_CDROM=3Dy
> # CONFIG_BLK_DEV_PCIESSD_MTIP32XX is not set
> # CONFIG_ZRAM is not set
> CONFIG_BLK_DEV_LOOP=3Dm
> CONFIG_BLK_DEV_LOOP_MIN_COUNT=3D8
> # CONFIG_BLK_DEV_DRBD is not set
> # CONFIG_BLK_DEV_NBD is not set
> # CONFIG_BLK_DEV_RAM is not set
> # CONFIG_ATA_OVER_ETH is not set
> CONFIG_VIRTIO_BLK=3Dy
> # CONFIG_BLK_DEV_RBD is not set
> # CONFIG_BLK_DEV_UBLK is not set
>=20
> #
> # NVME Support
> #
> # CONFIG_BLK_DEV_NVME is not set
> # CONFIG_NVME_FC is not set
> # CONFIG_NVME_TCP is not set
> # CONFIG_NVME_TARGET is not set
> # end of NVME Support
>=20
> #
> # Misc devices
> #
> # CONFIG_AD525X_DPOT is not set
> # CONFIG_DUMMY_IRQ is not set
> # CONFIG_PHANTOM is not set
> # CONFIG_RPMB is not set
> # CONFIG_TIFM_CORE is not set
> # CONFIG_ICS932S401 is not set
> # CONFIG_ENCLOSURE_SERVICES is not set
> # CONFIG_HP_ILO is not set
> # CONFIG_APDS9802ALS is not set
> # CONFIG_ISL29003 is not set
> # CONFIG_ISL29020 is not set
> # CONFIG_SENSORS_TSL2550 is not set
> # CONFIG_SENSORS_BH1770 is not set
> # CONFIG_HMC6352 is not set
> # CONFIG_DS1682 is not set
> # CONFIG_SRAM is not set
> # CONFIG_DW_XDATA_PCIE is not set
> # CONFIG_PCI_ENDPOINT_TEST is not set
> # CONFIG_XILINX_SDFEC is not set
> # CONFIG_OPEN_DICE is not set
> # CONFIG_NTSYNC is not set
> # CONFIG_VCPU_STALL_DETECTOR is not set
> # CONFIG_NSM is not set
> # CONFIG_MCHP_LAN966X_PCI is not set
> # CONFIG_TC9564_PCI is not set
> # CONFIG_C2PORT is not set
>=20
> #
> # EEPROM support
> #
> # CONFIG_EEPROM_MAX6875 is not set
> # CONFIG_EEPROM_93CX6 is not set
> # CONFIG_EEPROM_IDT_89HPESX is not set
> # end of EEPROM support
>=20
> # CONFIG_CB710_CORE is not set
> # CONFIG_SENSORS_LIS3_I2C is not set
> # CONFIG_ALTERA_STAPL is not set
> # CONFIG_BCM_VK is not set
> # CONFIG_MISC_ALCOR_PCI is not set
> # CONFIG_MISC_RTSX_PCI is not set
> # CONFIG_MISC_RTSX_USB is not set
> CONFIG_PVPANIC=3Dy
> CONFIG_PVPANIC_MMIO=3Dm
> CONFIG_PVPANIC_PCI=3Dm
> # CONFIG_MISC_RP1 is not set
> # end of Misc devices
>=20
> #
> # SCSI device support
> #
> CONFIG_SCSI_MOD=3Dy
> # CONFIG_RAID_ATTRS is not set
> CONFIG_SCSI_COMMON=3Dy
> CONFIG_SCSI=3Dy
> CONFIG_SCSI_DMA=3Dy
> # CONFIG_SCSI_PROC_FS is not set
> CONFIG_SCSI_LIB_KUNIT_TEST=3Dm
>=20
> #
> # SCSI support type (disk, tape, CD-ROM)
> #
> CONFIG_BLK_DEV_SD=3Dy
> # CONFIG_CHR_DEV_ST is not set
> CONFIG_BLK_DEV_SR=3Dy
> CONFIG_CHR_DEV_SG=3Dm
> CONFIG_BLK_DEV_BSG=3Dy
> # CONFIG_CHR_DEV_SCH is not set
> CONFIG_SCSI_CONSTANTS=3Dy
> # CONFIG_SCSI_LOGGING is not set
> CONFIG_SCSI_SCAN_ASYNC=3Dy
> CONFIG_SCSI_PROTO_TEST=3Dm
>=20
> #
> # SCSI Transports
> #
> # CONFIG_SCSI_SPI_ATTRS is not set
> # CONFIG_SCSI_FC_ATTRS is not set
> # CONFIG_SCSI_ISCSI_ATTRS is not set
> CONFIG_SCSI_SAS_ATTRS=3Dm
> # CONFIG_SCSI_SAS_LIBSAS is not set
> CONFIG_SCSI_SRP_ATTRS=3Dm
> # end of SCSI Transports
>=20
> CONFIG_SCSI_LOWLEVEL=3Dy
> # CONFIG_ISCSI_TCP is not set
> # CONFIG_ISCSI_BOOT_SYSFS is not set
> # CONFIG_SCSI_CXGB3_ISCSI is not set
> # CONFIG_SCSI_CXGB4_ISCSI is not set
> # CONFIG_SCSI_BNX2_ISCSI is not set
> # CONFIG_BE2ISCSI is not set
> # CONFIG_BLK_DEV_3W_XXXX_RAID is not set
> # CONFIG_SCSI_HPSA is not set
> # CONFIG_SCSI_3W_9XXX is not set
> # CONFIG_SCSI_3W_SAS is not set
> # CONFIG_SCSI_ACARD is not set
> # CONFIG_SCSI_AACRAID is not set
> # CONFIG_SCSI_AIC7XXX is not set
> # CONFIG_SCSI_AIC79XX is not set
> # CONFIG_SCSI_AIC94XX is not set
> # CONFIG_SCSI_MVSAS is not set
> # CONFIG_SCSI_MVUMI is not set
> # CONFIG_SCSI_ADVANSYS is not set
> # CONFIG_SCSI_ARCMSR is not set
> # CONFIG_SCSI_ESAS2R is not set
> # CONFIG_MEGARAID_NEWGEN is not set
> # CONFIG_MEGARAID_LEGACY is not set
> # CONFIG_MEGARAID_SAS is not set
> # CONFIG_SCSI_MPT3SAS is not set
> # CONFIG_SCSI_MPT2SAS is not set
> # CONFIG_SCSI_MPI3MR is not set
> # CONFIG_SCSI_LEAPRAID is not set
> # CONFIG_SCSI_SMARTPQI is not set
> # CONFIG_SCSI_HPTIOP is not set
> # CONFIG_SCSI_BUSLOGIC is not set
> # CONFIG_SCSI_MYRB is not set
> # CONFIG_SCSI_SNIC is not set
> # CONFIG_SCSI_DMX3191D is not set
> # CONFIG_SCSI_FDOMAIN_PCI is not set
> # CONFIG_SCSI_IPS is not set
> # CONFIG_SCSI_INITIO is not set
> # CONFIG_SCSI_INIA100 is not set
> # CONFIG_SCSI_STEX is not set
> # CONFIG_SCSI_SYM53C8XX_2 is not set
> # CONFIG_SCSI_IPR is not set
> # CONFIG_SCSI_QLOGIC_1280 is not set
> # CONFIG_SCSI_QLA_ISCSI is not set
> # CONFIG_SCSI_DC395x is not set
> # CONFIG_SCSI_AM53C974 is not set
> # CONFIG_SCSI_NSP32 is not set
> # CONFIG_SCSI_WD719X is not set
> # CONFIG_SCSI_DEBUG is not set
> # CONFIG_SCSI_MESH is not set
> # CONFIG_SCSI_MAC53C94 is not set
> # CONFIG_SCSI_PMCRAID is not set
> # CONFIG_SCSI_PM8001 is not set
> CONFIG_SCSI_VIRTIO=3Dy
> # CONFIG_SCSI_LOWLEVEL_PCMCIA is not set
> # CONFIG_SCSI_DH is not set
> # end of SCSI device support
>=20
> CONFIG_ATA=3Dy
> CONFIG_SATA_HOST=3Dy
> CONFIG_ATA_VERBOSE_ERROR=3Dy
> # CONFIG_ATA_FORCE is not set
> # CONFIG_SATA_PMP is not set
>=20
> #
> # Controllers with non-SFF native interface
> #
> # CONFIG_SATA_AHCI is not set
> # CONFIG_SATA_AHCI_PLATFORM is not set
> # CONFIG_AHCI_DWC is not set
> # CONFIG_AHCI_CEVA is not set
> # CONFIG_SATA_ACARD_AHCI is not set
> # CONFIG_SATA_SIL24 is not set
> CONFIG_ATA_SFF=3Dy
>=20
> #
> # SFF controllers with custom DMA interface
> #
> # CONFIG_PDC_ADMA is not set
> # CONFIG_SATA_QSTOR is not set
> # CONFIG_SATA_SX4 is not set
> CONFIG_ATA_BMDMA=3Dy
>=20
> #
> # SATA SFF controllers with BMDMA
> #
> # CONFIG_ATA_PIIX is not set
> # CONFIG_SATA_MV is not set
> # CONFIG_SATA_NV is not set
> # CONFIG_SATA_PROMISE is not set
> CONFIG_SATA_SIL=3Dy
> # CONFIG_SATA_SIS is not set
> # CONFIG_SATA_SVW is not set
> # CONFIG_SATA_ULI is not set
> # CONFIG_SATA_VIA is not set
> # CONFIG_SATA_VITESSE is not set
>=20
> #
> # PATA SFF controllers with BMDMA
> #
> # CONFIG_PATA_ALI is not set
> # CONFIG_PATA_AMD is not set
> # CONFIG_PATA_ARTOP is not set
> # CONFIG_PATA_ATIIXP is not set
> # CONFIG_PATA_ATP867X is not set
> # CONFIG_PATA_CMD64X is not set
> # CONFIG_PATA_CYPRESS is not set
> # CONFIG_PATA_EFAR is not set
> # CONFIG_PATA_HPT366 is not set
> # CONFIG_PATA_HPT37X is not set
> # CONFIG_PATA_HPT3X2N is not set
> # CONFIG_PATA_HPT3X3 is not set
> # CONFIG_PATA_IT8213 is not set
> # CONFIG_PATA_IT821X is not set
> # CONFIG_PATA_JMICRON is not set
> CONFIG_PATA_MACIO=3Dy
> # CONFIG_PATA_MARVELL is not set
> # CONFIG_PATA_NETCELL is not set
> # CONFIG_PATA_NINJA32 is not set
> # CONFIG_PATA_NS87415 is not set
> # CONFIG_PATA_OLDPIIX is not set
> # CONFIG_PATA_OPTIDMA is not set
> # CONFIG_PATA_PDC2027X is not set
> # CONFIG_PATA_PDC_OLD is not set
> # CONFIG_PATA_RADISYS is not set
> # CONFIG_PATA_RDC is not set
> # CONFIG_PATA_SCH is not set
> # CONFIG_PATA_SERVERWORKS is not set
> # CONFIG_PATA_SIL680 is not set
> # CONFIG_PATA_SIS is not set
> # CONFIG_PATA_TOSHIBA is not set
> # CONFIG_PATA_TRIFLEX is not set
> # CONFIG_PATA_VIA is not set
> # CONFIG_PATA_WINBOND is not set
>=20
> #
> # PIO-only SFF controllers
> #
> # CONFIG_PATA_CMD640_PCI is not set
> # CONFIG_PATA_MPIIX is not set
> # CONFIG_PATA_NS87410 is not set
> # CONFIG_PATA_OPTI is not set
> # CONFIG_PATA_PCMCIA is not set
> # CONFIG_PATA_OF_PLATFORM is not set
> # CONFIG_PATA_RZ1000 is not set
>=20
> #
> # Generic fallback / legacy drivers
> #
> # CONFIG_ATA_GENERIC is not set
> # CONFIG_PATA_LEGACY is not set
> CONFIG_MD=3Dy
> CONFIG_BLK_DEV_MD=3Dm
> CONFIG_MD_BITMAP=3Dy
> # CONFIG_MD_LLBITMAP is not set
> # CONFIG_MD_BITMAP_FILE is not set
> # CONFIG_MD_LINEAR is not set
> # CONFIG_MD_RAID0 is not set
> # CONFIG_MD_RAID1 is not set
> # CONFIG_MD_RAID10 is not set
> CONFIG_MD_RAID456=3Dm
> # CONFIG_BCACHE is not set
> CONFIG_BLK_DEV_DM_BUILTIN=3Dy
> CONFIG_BLK_DEV_DM=3Dm
> CONFIG_DM_DEBUG=3Dy
> CONFIG_DM_BUFIO=3Dm
> CONFIG_DM_DEBUG_BLOCK_MANAGER_LOCKING=3Dy
> # CONFIG_DM_DEBUG_BLOCK_STACK_TRACING is not set
> CONFIG_DM_BIO_PRISON=3Dm
> CONFIG_DM_PERSISTENT_DATA=3Dm
> # CONFIG_DM_UNSTRIPED is not set
> CONFIG_DM_CRYPT=3Dm
> # CONFIG_DM_SNAPSHOT is not set
> CONFIG_DM_THIN_PROVISIONING=3Dm
> # CONFIG_DM_CACHE is not set
> # CONFIG_DM_WRITECACHE is not set
> # CONFIG_DM_ERA is not set
> # CONFIG_DM_CLONE is not set
> # CONFIG_DM_MIRROR is not set
> # CONFIG_DM_RAID is not set
> # CONFIG_DM_ZERO is not set
> # CONFIG_DM_MULTIPATH is not set
> # CONFIG_DM_DELAY is not set
> # CONFIG_DM_DUST is not set
> CONFIG_DM_UEVENT=3Dy
> # CONFIG_DM_FLAKEY is not set
> # CONFIG_DM_VERITY is not set
> # CONFIG_DM_SWITCH is not set
> # CONFIG_DM_LOG_WRITES is not set
> # CONFIG_DM_INTEGRITY is not set
> # CONFIG_TARGET_CORE is not set
> # CONFIG_FUSION is not set
>=20
> #
> # IEEE 1394 (FireWire) support
> #
> CONFIG_FIREWIRE=3Dm
> CONFIG_FIREWIRE_KUNIT_UAPI_TEST=3Dm
> CONFIG_FIREWIRE_KUNIT_DEVICE_ATTRIBUTE_TEST=3Dm
> CONFIG_FIREWIRE_KUNIT_PACKET_SERDES_TEST=3Dm
> CONFIG_FIREWIRE_KUNIT_SELF_ID_SEQUENCE_HELPER_TEST=3Dm
> # CONFIG_FIREWIRE_KUNIT_NODE_TREE_TEST is not set
> CONFIG_FIREWIRE_KUNIT_CONFIG_ROM_PARSER_AND_GENERATOR_TEST=3Dm
> CONFIG_FIREWIRE_OHCI=3Dm
> CONFIG_FIREWIRE_KUNIT_OHCI_SERDES_TEST=3Dm
> CONFIG_FIREWIRE_SBP2=3Dm
> CONFIG_FIREWIRE_NET=3Dm
> # CONFIG_FIREWIRE_NOSY is not set
> # end of IEEE 1394 (FireWire) support
>=20
> CONFIG_MACINTOSH_DRIVERS=3Dy
> CONFIG_ADB=3Dy
> # CONFIG_ADB_CUDA is not set
> CONFIG_ADB_PMU=3Dy
> CONFIG_ADB_PMU_EVENT=3Dy
> CONFIG_ADB_PMU_LED=3Dy
> # CONFIG_ADB_PMU_LED_DISK is not set
> CONFIG_PMAC_APM_EMU=3Dm
> CONFIG_PMAC_MEDIABAY=3Dy
> CONFIG_INPUT_ADBHID=3Dy
> CONFIG_MAC_EMUMOUSEBTN=3Dm
> CONFIG_THERM_WINDTUNNEL=3Dm
> CONFIG_THERM_ADT746X=3Dm
> CONFIG_WINDFARM=3Dm
> # CONFIG_PMAC_RACKMETER is not set
> CONFIG_SENSORS_AMS=3Dm
> CONFIG_SENSORS_AMS_PMU=3Dy
> CONFIG_SENSORS_AMS_I2C=3Dy
> CONFIG_NETDEVICES=3Dy
> CONFIG_NET_CORE=3Dy
> # CONFIG_BONDING is not set
> # CONFIG_DUMMY is not set
> CONFIG_WIREGUARD=3Dm
> # CONFIG_WIREGUARD_DEBUG is not set
> # CONFIG_OVPN is not set
> # CONFIG_EQUALIZER is not set
> # CONFIG_NET_FC is not set
> # CONFIG_NET_TEAM is not set
> # CONFIG_MACVLAN is not set
> # CONFIG_IPVLAN is not set
> # CONFIG_VXLAN is not set
> # CONFIG_GENEVE is not set
> # CONFIG_BAREUDP is not set
> # CONFIG_GTP is not set
> # CONFIG_PFCP is not set
> # CONFIG_MACSEC is not set
> CONFIG_NETCONSOLE=3Dy
> # CONFIG_NETCONSOLE_EXTENDED_LOG is not set
> CONFIG_NETPOLL=3Dy
> CONFIG_NET_POLL_CONTROLLER=3Dy
> CONFIG_TUN=3Dm
> # CONFIG_TUN_VNET_CROSS_LE is not set
> # CONFIG_VETH is not set
> CONFIG_VIRTIO_NET=3Dm
> # CONFIG_NLMON is not set
> # CONFIG_NETKIT is not set
> CONFIG_SUNGEM_PHY=3Dy
> # CONFIG_ARCNET is not set
> CONFIG_ETHERNET=3Dy
> # CONFIG_NET_VENDOR_3COM is not set
> # CONFIG_NET_VENDOR_ADAPTEC is not set
> # CONFIG_NET_VENDOR_AGERE is not set
> # CONFIG_NET_VENDOR_ALACRITECH is not set
> # CONFIG_NET_VENDOR_ALIBABA is not set
> # CONFIG_ALTERA_TSE is not set
> # CONFIG_NET_VENDOR_AMAZON is not set
> # CONFIG_NET_VENDOR_AMD is not set
> # CONFIG_NET_VENDOR_APPLE is not set
> # CONFIG_NET_VENDOR_AQUANTIA is not set
> # CONFIG_NET_VENDOR_ARC is not set
> # CONFIG_NET_VENDOR_ASIX is not set
> # CONFIG_NET_VENDOR_ATHEROS is not set
> # CONFIG_NET_VENDOR_BROADCOM is not set
> # CONFIG_NET_VENDOR_CADENCE is not set
> # CONFIG_NET_VENDOR_CAVIUM is not set
> # CONFIG_NET_VENDOR_CHELSIO is not set
> # CONFIG_NET_VENDOR_CISCO is not set
> # CONFIG_NET_VENDOR_CORTINA is not set
> # CONFIG_NET_VENDOR_DAVICOM is not set
> # CONFIG_NET_VENDOR_DEC is not set
> # CONFIG_NET_VENDOR_DLINK is not set
> # CONFIG_NET_VENDOR_EMULEX is not set
> # CONFIG_NET_VENDOR_ENGLEDER is not set
> # CONFIG_NET_VENDOR_EZCHIP is not set
> # CONFIG_NET_VENDOR_FUNGIBLE is not set
> # CONFIG_NET_VENDOR_GOOGLE is not set
> # CONFIG_NET_VENDOR_HISILICON is not set
> # CONFIG_NET_VENDOR_HUAWEI is not set
> # CONFIG_NET_VENDOR_INTEL is not set
> # CONFIG_JME is not set
> # CONFIG_NET_VENDOR_LITEX is not set
> # CONFIG_NET_VENDOR_MARVELL is not set
> # CONFIG_NET_VENDOR_MELLANOX is not set
> # CONFIG_NET_VENDOR_META is not set
> # CONFIG_NET_VENDOR_MICREL is not set
> # CONFIG_NET_VENDOR_MICROCHIP is not set
> # CONFIG_NET_VENDOR_MICROSEMI is not set
> # CONFIG_NET_VENDOR_MICROSOFT is not set
> # CONFIG_NET_VENDOR_MUCSE is not set
> # CONFIG_NET_VENDOR_MYRI is not set
> # CONFIG_FEALNX is not set
> # CONFIG_NET_VENDOR_NI is not set
> # CONFIG_NET_VENDOR_NATSEMI is not set
> # CONFIG_NET_VENDOR_NEBULA_MATRIX is not set
> # CONFIG_NET_VENDOR_NETRONOME is not set
> # CONFIG_NET_VENDOR_NVIDIA is not set
> # CONFIG_NET_VENDOR_OKI is not set
> # CONFIG_ETHOC is not set
> # CONFIG_NET_VENDOR_PENSANDO is not set
> # CONFIG_NET_VENDOR_QLOGIC is not set
> # CONFIG_NET_VENDOR_BROCADE is not set
> # CONFIG_NET_VENDOR_QUALCOMM is not set
> # CONFIG_NET_VENDOR_RDC is not set
> # CONFIG_NET_VENDOR_REALTEK is not set
> # CONFIG_NET_VENDOR_RENESAS is not set
> # CONFIG_NET_VENDOR_ROCKER is not set
> # CONFIG_NET_VENDOR_SAMSUNG is not set
> # CONFIG_NET_VENDOR_SEEQ is not set
> # CONFIG_NET_VENDOR_SILAN is not set
> # CONFIG_NET_VENDOR_SIS is not set
> # CONFIG_NET_VENDOR_SOLARFLARE is not set
> # CONFIG_NET_VENDOR_SMSC is not set
> # CONFIG_NET_VENDOR_SOCIONEXT is not set
> # CONFIG_NET_VENDOR_STMICRO is not set
> CONFIG_NET_VENDOR_SUN=3Dy
> # CONFIG_HAPPYMEAL is not set
> CONFIG_SUNGEM=3Dy
> # CONFIG_CASSINI is not set
> # CONFIG_NIU is not set
> # CONFIG_NET_VENDOR_SYNOPSYS is not set
> # CONFIG_NET_VENDOR_TEHUTI is not set
> # CONFIG_NET_VENDOR_TI is not set
> # CONFIG_NET_VENDOR_VERTEXCOM is not set
> # CONFIG_NET_VENDOR_VIA is not set
> # CONFIG_NET_VENDOR_WANGXUN is not set
> # CONFIG_NET_VENDOR_WIZNET is not set
> # CONFIG_NET_VENDOR_XILINX is not set
> # CONFIG_NET_VENDOR_XIRCOM is not set
> # CONFIG_NET_VENDOR_ZTE is not set
> # CONFIG_FDDI is not set
> # CONFIG_PHYLIB is not set
>=20
> #
> # PCS device drivers
> #
> # CONFIG_PCS_XPCS is not set
> # end of PCS device drivers
>=20
> # CONFIG_PPP is not set
> # CONFIG_SLIP is not set
> # CONFIG_USB_NET_DRIVERS is not set
> CONFIG_WLAN=3Dy
> # CONFIG_WLAN_VENDOR_ADMTEK is not set
> # CONFIG_WLAN_VENDOR_ATH is not set
> # CONFIG_WLAN_VENDOR_ATMEL is not set
> CONFIG_WLAN_VENDOR_BROADCOM=3Dy
> # CONFIG_B43 is not set
> CONFIG_B43LEGACY=3Dm
> CONFIG_B43LEGACY_PCI_AUTOSELECT=3Dy
> CONFIG_B43LEGACY_PCICORE_AUTOSELECT=3Dy
> CONFIG_B43LEGACY_LEDS=3Dy
> CONFIG_B43LEGACY_HWRNG=3Dy
> CONFIG_B43LEGACY_DEBUG=3Dy
> CONFIG_B43LEGACY_DMA=3Dy
> CONFIG_B43LEGACY_PIO=3Dy
> CONFIG_B43LEGACY_DMA_AND_PIO_MODE=3Dy
> # CONFIG_B43LEGACY_DMA_MODE is not set
> # CONFIG_B43LEGACY_PIO_MODE is not set
> # CONFIG_BRCMSMAC is not set
> # CONFIG_BRCMFMAC is not set
> # CONFIG_WLAN_VENDOR_INTEL is not set
> # CONFIG_WLAN_VENDOR_INTERSIL is not set
> # CONFIG_WLAN_VENDOR_MARVELL is not set
> # CONFIG_WLAN_VENDOR_MEDIATEK is not set
> # CONFIG_WLAN_VENDOR_MICROCHIP is not set
> # CONFIG_WLAN_VENDOR_MORSEMICRO is not set
> # CONFIG_WLAN_VENDOR_NXP is not set
> # CONFIG_WLAN_VENDOR_PURELIFI is not set
> # CONFIG_WLAN_VENDOR_RALINK is not set
> CONFIG_WLAN_VENDOR_REALTEK=3Dy
> # CONFIG_RTL8180 is not set
> # CONFIG_RTL8187 is not set
> # CONFIG_RTL_CARDS is not set
> CONFIG_RTL8XXXU=3Dm
> # CONFIG_RTL8XXXU_UNTESTED is not set
> # CONFIG_RTW88 is not set
> # CONFIG_RTW89 is not set
> # CONFIG_WLAN_VENDOR_RSI is not set
> # CONFIG_WLAN_VENDOR_SILABS is not set
> # CONFIG_WLAN_VENDOR_ST is not set
> # CONFIG_WLAN_VENDOR_TI is not set
> # CONFIG_WLAN_VENDOR_ZYDAS is not set
> # CONFIG_WLAN_VENDOR_QUANTENNA is not set
> # CONFIG_MAC80211_HWSIM is not set
> # CONFIG_VIRT_WIFI is not set
> # CONFIG_WAN is not set
>=20
> #
> # Wireless WAN
> #
> # CONFIG_WWAN is not set
> # end of Wireless WAN
>=20
> # CONFIG_VMXNET3 is not set
> # CONFIG_NETDEVSIM is not set
> CONFIG_NET_FAILOVER=3Dm
>=20
> #
> # Input device support
> #
> CONFIG_INPUT=3Dy
> CONFIG_INPUT_LEDS=3Dm
> CONFIG_INPUT_FF_MEMLESS=3Dm
> # CONFIG_INPUT_SPARSEKMAP is not set
> # CONFIG_INPUT_MATRIXKMAP is not set
>=20
> #
> # Userland interfaces
> #
> # CONFIG_INPUT_MOUSEDEV is not set
> CONFIG_INPUT_JOYDEV=3Dm
> CONFIG_INPUT_EVDEV=3Dy
> CONFIG_INPUT_KUNIT_TEST=3Dm
> # CONFIG_INPUT_APMPOWER is not set
>=20
> #
> # Input Device Drivers
> #
> # CONFIG_INPUT_KEYBOARD is not set
> CONFIG_INPUT_MOUSE=3Dy
> # CONFIG_MOUSE_PS2 is not set
> # CONFIG_MOUSE_SERIAL is not set
> CONFIG_MOUSE_APPLETOUCH=3Dm
> # CONFIG_MOUSE_BCM5974 is not set
> # CONFIG_MOUSE_CYAPA is not set
> # CONFIG_MOUSE_ELAN_I2C is not set
> # CONFIG_MOUSE_VSXXXAA is not set
> # CONFIG_MOUSE_SYNAPTICS_I2C is not set
> # CONFIG_MOUSE_SYNAPTICS_USB is not set
> CONFIG_INPUT_JOYSTICK=3Dy
> # CONFIG_JOYSTICK_ANALOG is not set
> # CONFIG_JOYSTICK_A3D is not set
> # CONFIG_JOYSTICK_ADI is not set
> # CONFIG_JOYSTICK_COBRA is not set
> # CONFIG_JOYSTICK_GF2K is not set
> # CONFIG_JOYSTICK_GRIP is not set
> # CONFIG_JOYSTICK_GRIP_MP is not set
> # CONFIG_JOYSTICK_GUILLEMOT is not set
> # CONFIG_JOYSTICK_INTERACT is not set
> # CONFIG_JOYSTICK_SIDEWINDER is not set
> # CONFIG_JOYSTICK_TMDC is not set
> # CONFIG_JOYSTICK_IFORCE is not set
> # CONFIG_JOYSTICK_WARRIOR is not set
> # CONFIG_JOYSTICK_MAGELLAN is not set
> # CONFIG_JOYSTICK_SPACEORB is not set
> # CONFIG_JOYSTICK_SPACEBALL is not set
> # CONFIG_JOYSTICK_STINGER is not set
> # CONFIG_JOYSTICK_TWIDJOY is not set
> # CONFIG_JOYSTICK_ZHENHUA is not set
> # CONFIG_JOYSTICK_AS5011 is not set
> # CONFIG_JOYSTICK_JOYDUMP is not set
> CONFIG_JOYSTICK_XPAD=3Dm
> # CONFIG_JOYSTICK_XPAD_FF is not set
> CONFIG_JOYSTICK_XPAD_LEDS=3Dy
> # CONFIG_JOYSTICK_PXRC is not set
> # CONFIG_JOYSTICK_QWIIC is not set
> # CONFIG_JOYSTICK_FSIA6B is not set
> # CONFIG_JOYSTICK_SENSEHAT is not set
> # CONFIG_JOYSTICK_SEESAW is not set
> # CONFIG_INPUT_TABLET is not set
> # CONFIG_INPUT_TOUCHSCREEN is not set
> CONFIG_INPUT_MISC=3Dy
> # CONFIG_INPUT_AD714X is not set
> # CONFIG_INPUT_ATMEL_CAPTOUCH is not set
> # CONFIG_INPUT_AW86927 is not set
> # CONFIG_INPUT_BMA150 is not set
> # CONFIG_INPUT_E3X0_BUTTON is not set
> # CONFIG_INPUT_MMA8450 is not set
> # CONFIG_INPUT_ATI_REMOTE2 is not set
> # CONFIG_INPUT_KEYSPAN_REMOTE is not set
> # CONFIG_INPUT_KXTJ9 is not set
> # CONFIG_INPUT_POWERMATE is not set
> # CONFIG_INPUT_YEALINK is not set
> # CONFIG_INPUT_CM109 is not set
> CONFIG_INPUT_UINPUT=3Dm
> # CONFIG_INPUT_PCF8574 is not set
> # CONFIG_INPUT_DA7280_HAPTICS is not set
> # CONFIG_INPUT_ADXL34X is not set
> # CONFIG_INPUT_IMS_PCU is not set
> # CONFIG_INPUT_IQS269A is not set
> # CONFIG_INPUT_IQS626A is not set
> # CONFIG_INPUT_IQS7222 is not set
> # CONFIG_INPUT_ISA1200_HAPTIC is not set
> # CONFIG_INPUT_CMA3000 is not set
> # CONFIG_INPUT_DRV2665_HAPTICS is not set
> # CONFIG_INPUT_DRV2667_HAPTICS is not set
> # CONFIG_RMI4_CORE is not set
>=20
> #
> # Hardware I/O ports
> #
> # CONFIG_SERIO is not set
> CONFIG_ARCH_MIGHT_HAVE_PC_SERIO=3Dy
> # CONFIG_GAMEPORT is not set
> # end of Hardware I/O ports
> # end of Input device support
>=20
> #
> # Character devices
> #
> CONFIG_TTY=3Dy
> CONFIG_VT=3Dy
> CONFIG_CONSOLE_TRANSLATIONS=3Dy
> CONFIG_VT_CONSOLE=3Dy
> CONFIG_VT_HW_CONSOLE_BINDING=3Dy
> CONFIG_UNIX98_PTYS=3Dy
> # CONFIG_LEGACY_PTYS is not set
> # CONFIG_LEGACY_TIOCSTI is not set
> CONFIG_LDISC_AUTOLOAD=3Dy
>=20
> #
> # Serial drivers
> #
> CONFIG_SERIAL_EARLYCON=3Dy
> CONFIG_SERIAL_8250=3Dy
> # CONFIG_SERIAL_8250_16550A_VARIANTS is not set
> # CONFIG_SERIAL_8250_FINTEK is not set
> CONFIG_SERIAL_8250_CONSOLE=3Dy
> CONFIG_SERIAL_8250_PCILIB=3Dy
> CONFIG_SERIAL_8250_PCI=3Dy
> # CONFIG_SERIAL_8250_EXAR is not set
> # CONFIG_SERIAL_8250_MOXA_PCIE is not set
> CONFIG_SERIAL_8250_CS=3Dm
> CONFIG_SERIAL_8250_NR_UARTS=3D8
> CONFIG_SERIAL_8250_RUNTIME_UARTS=3D4
> # CONFIG_SERIAL_8250_EXTENDED is not set
> # CONFIG_SERIAL_8250_PCI1XXXX is not set
> CONFIG_SERIAL_8250_FSL=3Dy
> # CONFIG_SERIAL_8250_DW is not set
> # CONFIG_SERIAL_8250_RT288X is not set
> # CONFIG_SERIAL_8250_PERICOM is not set
> CONFIG_SERIAL_OF_PLATFORM=3Dy
>=20
> #
> # Non-8250 serial port support
> #
> # CONFIG_SERIAL_MAX310X is not set
> # CONFIG_SERIAL_UARTLITE is not set
> CONFIG_SERIAL_CORE=3Dy
> CONFIG_SERIAL_CORE_CONSOLE=3Dy
> # CONFIG_SERIAL_PMACZILOG is not set
> # CONFIG_SERIAL_JSM is not set
> # CONFIG_SERIAL_SIFIVE is not set
> # CONFIG_SERIAL_SCCNXP is not set
> # CONFIG_SERIAL_SC16IS7XX is not set
> # CONFIG_SERIAL_ALTERA_JTAGUART is not set
> # CONFIG_SERIAL_ALTERA_UART is not set
> # CONFIG_SERIAL_XILINX_PS_UART is not set
> # CONFIG_SERIAL_ARC is not set
> # CONFIG_SERIAL_RP2 is not set
> # CONFIG_SERIAL_FSL_LPUART is not set
> # CONFIG_SERIAL_FSL_LINFLEXUART is not set
> # CONFIG_SERIAL_CONEXANT_DIGICOLOR is not set
> # end of Serial drivers
>=20
> # CONFIG_SERIAL_NONSTANDARD is not set
> # CONFIG_PPC_EPAPR_HV_BYTECHAN is not set
> # CONFIG_N_GSM is not set
> # CONFIG_NOZOMI is not set
> # CONFIG_NULL_TTY is not set
> CONFIG_HVC_DRIVER=3Dy
> # CONFIG_HVC_UDBG is not set
> # CONFIG_SERIAL_DEV_BUS is not set
> # CONFIG_TTY_PRINTK is not set
> CONFIG_VIRTIO_CONSOLE=3Dy
> # CONFIG_IPMI_HANDLER is not set
> CONFIG_HW_RANDOM=3Dm
> # CONFIG_HW_RANDOM_TIMERIOMEM is not set
> # CONFIG_HW_RANDOM_BA431 is not set
> CONFIG_HW_RANDOM_VIRTIO=3Dm
> # CONFIG_HW_RANDOM_CCTRNG is not set
> # CONFIG_HW_RANDOM_XIPHERA is not set
> CONFIG_DEVMEM=3Dy
> CONFIG_NVRAM=3Dm
> CONFIG_DEVPORT=3Dy
> # CONFIG_TCG_TPM is not set
> # CONFIG_XILLYBUS is not set
> # CONFIG_XILLYUSB is not set
> # end of Character devices
>=20
> #
> # I2C support
> #
> CONFIG_I2C=3Dy
> CONFIG_I2C_BOARDINFO=3Dy
> CONFIG_I2C_CHARDEV=3Dm
> # CONFIG_I2C_MUX is not set
> CONFIG_I2C_HELPER_AUTO=3Dy
> CONFIG_I2C_ALGOBIT=3Dm
>=20
> #
> # I2C Hardware Bus support
> #
>=20
> #
> # PC SMBus host controller drivers
> #
> # CONFIG_I2C_ALI1535 is not set
> # CONFIG_I2C_ALI1563 is not set
> # CONFIG_I2C_ALI15X3 is not set
> # CONFIG_I2C_AMD756 is not set
> # CONFIG_I2C_AMD8111 is not set
> # CONFIG_I2C_I801 is not set
> # CONFIG_I2C_ISCH is not set
> # CONFIG_I2C_PIIX4 is not set
> # CONFIG_I2C_NFORCE2 is not set
> # CONFIG_I2C_NVIDIA_GPU is not set
> # CONFIG_I2C_SIS5595 is not set
> # CONFIG_I2C_SIS630 is not set
> # CONFIG_I2C_SIS96X is not set
> # CONFIG_I2C_VIA is not set
> # CONFIG_I2C_VIAPRO is not set
>=20
> #
> # Mac SMBus host controller drivers
> #
> CONFIG_I2C_POWERMAC=3Dy
>=20
> #
> # I2C system bus drivers (mostly embedded / system-on-chip)
> #
> # CONFIG_I2C_DESIGNWARE_CORE is not set
> # CONFIG_I2C_MPC is not set
> # CONFIG_I2C_OCORES is not set
> # CONFIG_I2C_PCA_PLATFORM is not set
> # CONFIG_I2C_SIMTEC is not set
> # CONFIG_I2C_XILINX is not set
>=20
> #
> # External I2C/SMBus adapter drivers
> #
> # CONFIG_I2C_DIOLAN_U2C is not set
> # CONFIG_I2C_CP2615 is not set
> # CONFIG_I2C_PCI1XXXX is not set
> # CONFIG_I2C_ROBOTFUZZ_OSIF is not set
> # CONFIG_I2C_TAOS_EVM is not set
> # CONFIG_I2C_TINY_USB is not set
>=20
> #
> # Other I2C/SMBus bus drivers
> #
> # CONFIG_I2C_VIRTIO is not set
> # end of I2C Hardware Bus support
>=20
> # CONFIG_I2C_STUB is not set
> # CONFIG_I2C_SLAVE is not set
> # CONFIG_I2C_DYNAMIC_TIMEOUT is not set
> # CONFIG_I2C_DEBUG_CORE is not set
> # CONFIG_I2C_DEBUG_ALGO is not set
> # CONFIG_I2C_DEBUG_BUS is not set
> # end of I2C support
>=20
> # CONFIG_I3C is not set
> CONFIG_I3C_OR_I2C=3Dy
> # CONFIG_SPI is not set
> # CONFIG_SPMI is not set
> # CONFIG_HSI is not set
> # CONFIG_PPS is not set
>=20
> #
> # PTP clock support
> #
> # CONFIG_PTP_1588_CLOCK is not set
> CONFIG_PTP_1588_CLOCK_OPTIONAL=3Dy
>=20
> #
> # Enable PHYLIB and NETWORK_PHY_TIMESTAMPING to see the additional clocks.
> #
> # end of PTP clock support
>=20
> #
> # DPLL device support
> #
> # end of DPLL device support
>=20
> # CONFIG_PINCTRL is not set
> CONFIG_GPIOLIB_LEGACY=3Dy
> # CONFIG_GPIOLIB is not set
> # CONFIG_W1 is not set
> # CONFIG_POWER_RESET is not set
> # CONFIG_POWER_SEQUENCING is not set
> CONFIG_POWER_SUPPLY=3Dy
> # CONFIG_POWER_SUPPLY_DEBUG is not set
> CONFIG_APM_POWER=3Dm
> # CONFIG_IP5XXX_POWER is not set
> # CONFIG_TEST_POWER is not set
> # CONFIG_CHARGER_ADP5061 is not set
> # CONFIG_BATTERY_CHAGALL is not set
> # CONFIG_BATTERY_CW2015 is not set
> # CONFIG_BATTERY_DS2780 is not set
> # CONFIG_BATTERY_DS2781 is not set
> # CONFIG_BATTERY_DS2782 is not set
> CONFIG_BATTERY_PMU=3Dm
> # CONFIG_BATTERY_SAMSUNG_SDI is not set
> # CONFIG_BATTERY_S2MU005 is not set
> # CONFIG_BATTERY_SBS is not set
> # CONFIG_CHARGER_SBS is not set
> # CONFIG_BATTERY_BQ27XXX is not set
> # CONFIG_BATTERY_MAX17042 is not set
> # CONFIG_BATTERY_MAX1720X is not set
> # CONFIG_CHARGER_MAX8903 is not set
> # CONFIG_CHARGER_LP8727 is not set
> # CONFIG_CHARGER_LTC4162L is not set
> # CONFIG_CHARGER_DETECTOR_MAX14656 is not set
> # CONFIG_CHARGER_MAX77976 is not set
> # CONFIG_CHARGER_MAX8971 is not set
> # CONFIG_CHARGER_BQ2415X is not set
> # CONFIG_CHARGER_BQ25630 is not set
> # CONFIG_BATTERY_GAUGE_LTC2941 is not set
> # CONFIG_BATTERY_GOLDFISH is not set
> # CONFIG_BATTERY_RT5033 is not set
> # CONFIG_CHARGER_RT9756 is not set
> # CONFIG_CHARGER_BD99954 is not set
> # CONFIG_BATTERY_UG3105 is not set
> # CONFIG_FUEL_GAUGE_MM8013 is not set
> CONFIG_HWMON=3Dm
> CONFIG_HWMON_DEBUG_CHIP=3Dy
>=20
> #
> # Native drivers
> #
> # CONFIG_SENSORS_AD7414 is not set
> # CONFIG_SENSORS_AD7418 is not set
> # CONFIG_SENSORS_ADM1025 is not set
> # CONFIG_SENSORS_ADM1026 is not set
> # CONFIG_SENSORS_ADM1029 is not set
> # CONFIG_SENSORS_ADM1031 is not set
> # CONFIG_SENSORS_ADM1177 is not set
> # CONFIG_SENSORS_ADM9240 is not set
> # CONFIG_SENSORS_ADT7410 is not set
> # CONFIG_SENSORS_ADT7411 is not set
> # CONFIG_SENSORS_ADT7462 is not set
> # CONFIG_SENSORS_ADT7470 is not set
> # CONFIG_SENSORS_ADT7475 is not set
> # CONFIG_SENSORS_AHT10 is not set
> # CONFIG_SENSORS_AQUACOMPUTER_D5NEXT is not set
> # CONFIG_SENSORS_AS370 is not set
> # CONFIG_SENSORS_ASC7621 is not set
> # CONFIG_SENSORS_ASUS_ROG_RYUJIN is not set
> # CONFIG_SENSORS_AXI_FAN_CONTROL is not set
> # CONFIG_SENSORS_KB9002 is not set
> # CONFIG_SENSORS_ARCTIC_FAN_CONTROLLER is not set
> # CONFIG_SENSORS_ATXP1 is not set
> # CONFIG_SENSORS_CHIPCAP2 is not set
> # CONFIG_SENSORS_CORSAIR_CPRO is not set
> # CONFIG_SENSORS_CORSAIR_PSU is not set
> CONFIG_SENSORS_DRIVETEMP=3Dm
> # CONFIG_SENSORS_DS620 is not set
> # CONFIG_SENSORS_DS1621 is not set
> # CONFIG_SENSORS_I5K_AMB is not set
> # CONFIG_SENSORS_F75375S is not set
> # CONFIG_SENSORS_GIGABYTE_WATERFORCE is not set
> # CONFIG_SENSORS_GL518SM is not set
> # CONFIG_SENSORS_GL520SM is not set
> # CONFIG_SENSORS_G760A is not set
> # CONFIG_SENSORS_G762 is not set
> # CONFIG_SENSORS_HIH6130 is not set
> # CONFIG_SENSORS_HS3001 is not set
> # CONFIG_SENSORS_HTU31 is not set
> # CONFIG_SENSORS_ISL28022 is not set
> # CONFIG_SENSORS_JC42 is not set
> # CONFIG_SENSORS_POWERZ is not set
> # CONFIG_SENSORS_POWR1220 is not set
> # CONFIG_SENSORS_LINEAGE is not set
> # CONFIG_SENSORS_LTC2945 is not set
> # CONFIG_SENSORS_LTC2947_I2C is not set
> # CONFIG_SENSORS_LTC2990 is not set
> # CONFIG_SENSORS_LTC2991 is not set
> # CONFIG_SENSORS_LTC4151 is not set
> # CONFIG_SENSORS_LTC4215 is not set
> # CONFIG_SENSORS_LTC4222 is not set
> # CONFIG_SENSORS_LTC4245 is not set
> # CONFIG_SENSORS_LTC4260 is not set
> # CONFIG_SENSORS_LTC4261 is not set
> # CONFIG_SENSORS_LTC4282 is not set
> # CONFIG_SENSORS_LTC4283 is not set
> # CONFIG_SENSORS_MAX127 is not set
> # CONFIG_SENSORS_MAX16065 is not set
> # CONFIG_SENSORS_MAX1619 is not set
> # CONFIG_SENSORS_MAX1668 is not set
> # CONFIG_SENSORS_MAX197 is not set
> # CONFIG_SENSORS_MAX31730 is not set
> # CONFIG_SENSORS_MAX31760 is not set
> # CONFIG_MAX31827 is not set
> # CONFIG_SENSORS_MAX6620 is not set
> # CONFIG_SENSORS_MAX6621 is not set
> # CONFIG_SENSORS_MAX6639 is not set
> # CONFIG_SENSORS_MAX6650 is not set
> # CONFIG_SENSORS_MAX6697 is not set
> # CONFIG_SENSORS_MAX31790 is not set
> # CONFIG_SENSORS_MC34VR500 is not set
> # CONFIG_SENSORS_MCP3021 is not set
> # CONFIG_SENSORS_MCP9982 is not set
> # CONFIG_SENSORS_TC654 is not set
> # CONFIG_SENSORS_TPS23861 is not set
> # CONFIG_SENSORS_MR75203 is not set
> # CONFIG_SENSORS_LM63 is not set
> # CONFIG_SENSORS_LM73 is not set
> # CONFIG_SENSORS_LM75 is not set
> # CONFIG_SENSORS_LM77 is not set
> # CONFIG_SENSORS_LM78 is not set
> # CONFIG_SENSORS_LM80 is not set
> # CONFIG_SENSORS_LM83 is not set
> # CONFIG_SENSORS_LM85 is not set
> # CONFIG_SENSORS_LM87 is not set
> # CONFIG_SENSORS_LM90 is not set
> # CONFIG_SENSORS_LM92 is not set
> # CONFIG_SENSORS_LM93 is not set
> # CONFIG_SENSORS_LM95234 is not set
> # CONFIG_SENSORS_LM95241 is not set
> # CONFIG_SENSORS_LM95245 is not set
> # CONFIG_SENSORS_NCT6775_I2C is not set
> # CONFIG_SENSORS_NCT7363 is not set
> # CONFIG_SENSORS_NCT7802 is not set
> # CONFIG_SENSORS_NPCM7XX is not set
> # CONFIG_SENSORS_NZXT_KRAKEN2 is not set
> # CONFIG_SENSORS_NZXT_KRAKEN3 is not set
> # CONFIG_SENSORS_NZXT_SMART2 is not set
> # CONFIG_SENSORS_OCC_P8_I2C is not set
> # CONFIG_SENSORS_PCF8591 is not set
> # CONFIG_PMBUS is not set
> # CONFIG_SENSORS_PT5161L is not set
> # CONFIG_SENSORS_SHT21 is not set
> # CONFIG_SENSORS_SHT3x is not set
> # CONFIG_SENSORS_SHT4x is not set
> # CONFIG_SENSORS_SHTC1 is not set
> # CONFIG_SENSORS_SIS5595 is not set
> # CONFIG_SENSORS_EMC1403 is not set
> # CONFIG_SENSORS_EMC1812 is not set
> # CONFIG_SENSORS_EMC2103 is not set
> # CONFIG_SENSORS_EMC2305 is not set
> # CONFIG_SENSORS_EMC6W201 is not set
> # CONFIG_SENSORS_SMSC47M192 is not set
> # CONFIG_SENSORS_STTS751 is not set
> # CONFIG_SENSORS_ADC128D818 is not set
> # CONFIG_SENSORS_ADS7828 is not set
> # CONFIG_SENSORS_AMC6821 is not set
> # CONFIG_SENSORS_INA209 is not set
> # CONFIG_SENSORS_INA2XX is not set
> # CONFIG_SENSORS_INA238 is not set
> # CONFIG_SENSORS_INA3221 is not set
> # CONFIG_SENSORS_SPD5118 is not set
> # CONFIG_SENSORS_TC74 is not set
> # CONFIG_SENSORS_THMC50 is not set
> # CONFIG_SENSORS_TMP102 is not set
> # CONFIG_SENSORS_TMP103 is not set
> # CONFIG_SENSORS_TMP108 is not set
> # CONFIG_SENSORS_TMP401 is not set
> # CONFIG_SENSORS_TMP421 is not set
> # CONFIG_SENSORS_TMP464 is not set
> # CONFIG_SENSORS_TMP513 is not set
> # CONFIG_SENSORS_TSC1641 is not set
> # CONFIG_SENSORS_VIA686A is not set
> # CONFIG_SENSORS_VT8231 is not set
> # CONFIG_SENSORS_W83773G is not set
> # CONFIG_SENSORS_W83781D is not set
> # CONFIG_SENSORS_W83791D is not set
> # CONFIG_SENSORS_W83792D is not set
> # CONFIG_SENSORS_W83793 is not set
> # CONFIG_SENSORS_W83795 is not set
> # CONFIG_SENSORS_W83L785TS is not set
> # CONFIG_SENSORS_W83L786NG is not set
> # CONFIG_THERMAL is not set
> # CONFIG_WATCHDOG is not set
> CONFIG_SSB_POSSIBLE=3Dy
> CONFIG_SSB=3Dm
> CONFIG_SSB_SPROM=3Dy
> CONFIG_SSB_PCIHOST_POSSIBLE=3Dy
> CONFIG_SSB_PCIHOST=3Dy
> CONFIG_SSB_B43_PCI_BRIDGE=3Dy
> CONFIG_SSB_PCMCIAHOST_POSSIBLE=3Dy
> CONFIG_SSB_PCMCIAHOST=3Dy
> CONFIG_SSB_DRIVER_PCICORE_POSSIBLE=3Dy
> CONFIG_SSB_DRIVER_PCICORE=3Dy
> CONFIG_BCMA_POSSIBLE=3Dy
> # CONFIG_BCMA is not set
>=20
> #
> # Multifunction device drivers
> #
> # CONFIG_MFD_ADP5585 is not set
> # CONFIG_MFD_ACT8945A is not set
> # CONFIG_MFD_AS3711 is not set
> # CONFIG_MFD_SMPRO is not set
> # CONFIG_MFD_AS3722 is not set
> # CONFIG_PMIC_ADP5520 is not set
> # CONFIG_MFD_ATMEL_FLEXCOM is not set
> # CONFIG_MFD_ATMEL_HLCDC is not set
> # CONFIG_MFD_BCM590XX is not set
> # CONFIG_MFD_BD9571MWV is not set
> # CONFIG_MFD_AXP20X_I2C is not set
> # CONFIG_MFD_CS40L50_I2C is not set
> # CONFIG_MFD_CS42L43_I2C is not set
> # CONFIG_MFD_LOCHNAGAR is not set
> # CONFIG_MFD_MADERA is not set
> # CONFIG_PMIC_DA903X is not set
> # CONFIG_MFD_DA9052_I2C is not set
> # CONFIG_MFD_DA9055 is not set
> # CONFIG_MFD_DA9062 is not set
> # CONFIG_MFD_DA9063 is not set
> # CONFIG_MFD_DA9150 is not set
> # CONFIG_MFD_DLN2 is not set
> # CONFIG_MFD_GATEWORKS_GSC is not set
> # CONFIG_MFD_MC13XXX_I2C is not set
> # CONFIG_MFD_MP2629 is not set
> # CONFIG_MFD_PF1550 is not set
> # CONFIG_MFD_HI6421_PMIC is not set
> # CONFIG_LPC_ICH is not set
> # CONFIG_LPC_SCH is not set
> # CONFIG_MFD_IQS62X is not set
> # CONFIG_MFD_JANZ_CMODIO is not set
> # CONFIG_MFD_KEMPLD is not set
> # CONFIG_MFD_88PM800 is not set
> # CONFIG_MFD_88PM805 is not set
> # CONFIG_MFD_88PM860X is not set
> # CONFIG_MFD_88PM886_PMIC is not set
> # CONFIG_MFD_MAX5970 is not set
> # CONFIG_MFD_MAX14577 is not set
> # CONFIG_MFD_MAX77541 is not set
> # CONFIG_MFD_MAX77620 is not set
> # CONFIG_MFD_MAX77650 is not set
> # CONFIG_MFD_MAX77686 is not set
> # CONFIG_MFD_MAX77693 is not set
> # CONFIG_MFD_MAX77705 is not set
> # CONFIG_MFD_MAX77714 is not set
> # CONFIG_MFD_MAX77759 is not set
> # CONFIG_MFD_MAX77843 is not set
> # CONFIG_MFD_MAX8907 is not set
> # CONFIG_MFD_MAX8925 is not set
> # CONFIG_MFD_MAX8997 is not set
> # CONFIG_MFD_MAX8998 is not set
> # CONFIG_MFD_MT6360 is not set
> # CONFIG_MFD_MT6370 is not set
> # CONFIG_MFD_MT6397 is not set
> # CONFIG_MFD_MENF21BMC is not set
> # CONFIG_MFD_NCT6694 is not set
> # CONFIG_MFD_VIPERBOARD is not set
> # CONFIG_MFD_NTXEC is not set
> # CONFIG_MFD_RETU is not set
> # CONFIG_MFD_SY7636A is not set
> # CONFIG_MFD_RDC321X is not set
> # CONFIG_MFD_RT4831 is not set
> # CONFIG_MFD_RT5033 is not set
> # CONFIG_MFD_RT5120 is not set
> # CONFIG_MFD_RC5T583 is not set
> # CONFIG_MFD_RK8XX_I2C is not set
> # CONFIG_MFD_RN5T618 is not set
> # CONFIG_MFD_SEC_I2C is not set
> # CONFIG_MFD_SI476X_CORE is not set
> # CONFIG_MFD_SM501 is not set
> # CONFIG_MFD_SKY81452 is not set
> # CONFIG_MFD_STMPE is not set
> # CONFIG_MFD_SYSCON is not set
> # CONFIG_MFD_LP3943 is not set
> # CONFIG_MFD_LP8788 is not set
> # CONFIG_MFD_TI_LMU is not set
> # CONFIG_MFD_BQ257XX is not set
> # CONFIG_MFD_PALMAS is not set
> # CONFIG_TPS6105X is not set
> # CONFIG_TPS6507X is not set
> # CONFIG_MFD_TPS65086 is not set
> # CONFIG_MFD_TPS65090 is not set
> # CONFIG_MFD_TPS65217 is not set
> # CONFIG_MFD_TI_LP873X is not set
> # CONFIG_MFD_TI_LP87565 is not set
> # CONFIG_MFD_TPS65218 is not set
> # CONFIG_MFD_TPS65219 is not set
> # CONFIG_MFD_TPS6586X is not set
> # CONFIG_MFD_TPS65912_I2C is not set
> # CONFIG_MFD_TPS6594_I2C is not set
> # CONFIG_TWL4030_CORE is not set
> # CONFIG_TWL6040_CORE is not set
> # CONFIG_MFD_LM3533 is not set
> # CONFIG_MFD_TC3589X is not set
> # CONFIG_MFD_TQMX86 is not set
> # CONFIG_MFD_VX855 is not set
> # CONFIG_MFD_ARIZONA_I2C is not set
> # CONFIG_MFD_WM8400 is not set
> # CONFIG_MFD_WM831X_I2C is not set
> # CONFIG_MFD_WM8350_I2C is not set
> # CONFIG_MFD_WM8994 is not set
> # CONFIG_MFD_ROHM_BD718XX is not set
> # CONFIG_MFD_ROHM_BD71828 is not set
> # CONFIG_MFD_ROHM_BD957XMUF is not set
> # CONFIG_MFD_ROHM_BD96801 is not set
> # CONFIG_MFD_STPMIC1 is not set
> # CONFIG_MFD_STMFX is not set
> # CONFIG_MFD_ATC260X_I2C is not set
> # CONFIG_MFD_QCOM_PM8008 is not set
> # CONFIG_MFD_RSMU_I2C is not set
> # CONFIG_MFD_MAX7360 is not set
> # end of Multifunction device drivers
>=20
> # CONFIG_REGULATOR is not set
> # CONFIG_RC_CORE is not set
> CONFIG_CEC_CORE=3Dm
>=20
> #
> # CEC support
> #
> # CONFIG_MEDIA_CEC_SUPPORT is not set
> # end of CEC support
>=20
> # CONFIG_MEDIA_SUPPORT is not set
>=20
> #
> # Graphics support
> #
> CONFIG_APERTURE_HELPERS=3Dy
> CONFIG_VIDEO=3Dy
> # CONFIG_AUXDISPLAY is not set
> # CONFIG_AGP is not set
> CONFIG_GPU_BUDDY=3Dy
> CONFIG_GPU_BUDDY_KUNIT_TEST=3Dm
> CONFIG_DRM=3Dy
>=20
> #
> # DRM debugging options
> #
> # CONFIG_DRM_DEBUG_MM is not set
> CONFIG_DRM_KUNIT_TEST_HELPERS=3Dm
> CONFIG_DRM_KUNIT_TEST=3Dm
> CONFIG_DRM_SCHED_KUNIT_TEST=3Dm
> CONFIG_DRM_EXPORT_FOR_TESTS=3Dy
> # end of DRM debugging options
>=20
> CONFIG_DRM_KMS_HELPER=3Dy
> CONFIG_DRM_DRAW=3Dy
> CONFIG_DRM_PANIC=3Dy
> CONFIG_DRM_PANIC_FOREGROUND_COLOR=3D0xffffff
> CONFIG_DRM_PANIC_BACKGROUND_COLOR=3D0x000000
> # CONFIG_DRM_PANIC_DEBUG is not set
> CONFIG_DRM_PANIC_SCREEN=3D"user"
> CONFIG_DRM_PANIC_HELPER=3Dy
> # CONFIG_DRM_RAS is not set
> # CONFIG_DRM_DEBUG_DP_MST_TOPOLOGY_REFS is not set
> CONFIG_DRM_DEBUG_MODESET_LOCK=3Dy
> CONFIG_DRM_CLIENT=3Dy
> CONFIG_DRM_CLIENT_LIB=3Dm
> CONFIG_DRM_CLIENT_SELECTION=3Dm
> CONFIG_DRM_CLIENT_SETUP=3Dy
>=20
> #
> # Supported DRM clients
> #
> CONFIG_DRM_FBDEV_EMULATION=3Dy
> CONFIG_DRM_FBDEV_OVERALLOC=3D100
> # CONFIG_DRM_FBDEV_LEAK_PHYS_SMEM is not set
> CONFIG_DRM_CLIENT_LOG=3Dy
> CONFIG_DRM_CLIENT_DEFAULT_FBDEV=3Dy
> # CONFIG_DRM_CLIENT_DEFAULT_LOG is not set
> CONFIG_DRM_CLIENT_DEFAULT=3D"fbdev"
> # end of Supported DRM clients
>=20
> # CONFIG_DRM_LOAD_EDID_FIRMWARE is not set
> CONFIG_DRM_DISPLAY_HELPER=3Dm
> CONFIG_DRM_BRIDGE_CONNECTOR=3Dy
> # CONFIG_DRM_DISPLAY_DP_AUX_CEC is not set
> # CONFIG_DRM_DISPLAY_DP_AUX_CHARDEV is not set
> CONFIG_DRM_DISPLAY_DP_HELPER=3Dy
> CONFIG_DRM_DISPLAY_HDMI_AUDIO_HELPER=3Dy
> CONFIG_DRM_DISPLAY_HDMI_CEC_HELPER=3Dy
> CONFIG_DRM_DISPLAY_HDMI_HELPER=3Dy
> CONFIG_DRM_DISPLAY_HDMI_STATE_HELPER=3Dy
> CONFIG_DRM_TTM=3Dm
> CONFIG_DRM_EXEC=3Dm
> CONFIG_DRM_BUDDY=3Dm
> CONFIG_DRM_TTM_HELPER=3Dm
> CONFIG_DRM_GEM_SHMEM_HELPER=3Dm
> CONFIG_DRM_SUBALLOC_HELPER=3Dm
> CONFIG_DRM_SCHED=3Dm
> # CONFIG_DRM_AMDGPU is not set
>=20
> #
> # ARM devices
> #
> # end of ARM devices
>=20
> # CONFIG_DRM_AST is not set
> CONFIG_DRM_BRIDGE=3Dy
> CONFIG_DRM_PANEL_BRIDGE=3Dy
>=20
> #
> # Display Interface Bridges
> #
> # CONFIG_DRM_CHIPONE_ICN6211 is not set
> # CONFIG_DRM_CHRONTEL_CH7033 is not set
> # CONFIG_DRM_DISPLAY_CONNECTOR is not set
> # CONFIG_DRM_I2C_NXP_TDA998X is not set
> # CONFIG_DRM_ITE_IT6263 is not set
> # CONFIG_DRM_ITE_IT6505 is not set
> # CONFIG_DRM_LONTIUM_LT8912B is not set
> # CONFIG_DRM_LONTIUM_LT9211 is not set
> # CONFIG_DRM_LONTIUM_LT9611 is not set
> # CONFIG_DRM_LONTIUM_LT9611UXC is not set
> # CONFIG_DRM_LONTIUM_LT8713SX is not set
> # CONFIG_DRM_ITE_IT66121 is not set
> # CONFIG_DRM_LVDS_CODEC is not set
> # CONFIG_DRM_MEGACHIPS_STDPXXXX_GE_B850V3_FW is not set
> # CONFIG_DRM_NXP_PTN3460 is not set
> # CONFIG_DRM_PARADE_PS8622 is not set
> # CONFIG_DRM_PARADE_PS8640 is not set
> # CONFIG_DRM_SIL_SII8620 is not set
> # CONFIG_DRM_SII902X is not set
> # CONFIG_DRM_SII9234 is not set
> # CONFIG_DRM_SIMPLE_BRIDGE is not set
> # CONFIG_DRM_THINE_THC63LVD1024 is not set
> # CONFIG_DRM_TOSHIBA_TC358762 is not set
> # CONFIG_DRM_TOSHIBA_TC358764 is not set
> # CONFIG_DRM_TOSHIBA_TC358767 is not set
> # CONFIG_DRM_TOSHIBA_TC358768 is not set
> # CONFIG_DRM_TOSHIBA_TC358775 is not set
> # CONFIG_DRM_TI_DLPC3433 is not set
> # CONFIG_DRM_TI_TDP158 is not set
> # CONFIG_DRM_TI_TFP410 is not set
> # CONFIG_DRM_TI_SN65DSI83 is not set
> # CONFIG_DRM_TI_SN65DSI86 is not set
> # CONFIG_DRM_TI_TPD12S015 is not set
> # CONFIG_DRM_WAVESHARE_BRIDGE is not set
> # CONFIG_DRM_ANALOGIX_ANX6345 is not set
> # CONFIG_DRM_ANALOGIX_ANX78XX is not set
> # CONFIG_DRM_I2C_ADV7511 is not set
> # CONFIG_DRM_CDNS_DSI is not set
> # CONFIG_DRM_CDNS_MHDP8546 is not set
> # end of Display Interface Bridges
>=20
> # CONFIG_DRM_ETNAVIV is not set
> # CONFIG_DRM_GUD is not set
> # CONFIG_DRM_HISI_HIBMC is not set
> # CONFIG_DRM_LOGICVC is not set
> # CONFIG_DRM_MGAG200 is not set
> # CONFIG_DRM_NOUVEAU is not set
> CONFIG_DRM_PANEL=3Dy
>=20
> #
> # Display Panels
> #
> # CONFIG_DRM_PANEL_LVDS is not set
> # CONFIG_DRM_PANEL_OLIMEX_LCD_OLINUXINO is not set
> # CONFIG_DRM_PANEL_SAMSUNG_S6E88A0_AMS452EF01 is not set
> # CONFIG_DRM_PANEL_SAMSUNG_ATNA33XC20 is not set
> # CONFIG_DRM_PANEL_SAMSUNG_S6D7AA0 is not set
> # CONFIG_DRM_PANEL_SAMSUNG_S6E63M0 is not set
> # CONFIG_DRM_PANEL_SAMSUNG_S6E8AA0 is not set
> # CONFIG_DRM_PANEL_SAMSUNG_S6E8FC0 is not set
> # CONFIG_DRM_PANEL_SEIKO_43WVF1G is not set
> # CONFIG_DRM_PANEL_EDP is not set
> # CONFIG_DRM_PANEL_SIMPLE is not set
> # end of Display Panels
>=20
> # CONFIG_DRM_QXL is not set
> CONFIG_DRM_RADEON=3Dm
> CONFIG_DRM_RADEON_USERPTR=3Dy
> # CONFIG_DRM_ST7571 is not set
> # CONFIG_DRM_SSD130X is not set
>=20
> #
> # Drivers for system framebuffers
> #
> CONFIG_DRM_SYSFB_HELPER=3Dm
> # CONFIG_DRM_OFDRM is not set
> # CONFIG_DRM_SIMPLEDRM is not set
> # end of Drivers for system framebuffers
>=20
> # CONFIG_DRM_ARCPGU is not set
> CONFIG_DRM_BOCHS=3Dm
> # CONFIG_DRM_CIRRUS_QEMU is not set
> # CONFIG_DRM_GM12U320 is not set
> # CONFIG_DRM_UDL is not set
> CONFIG_DRM_VGEM=3Dm
> CONFIG_DRM_VIRTIO_GPU=3Dm
> CONFIG_DRM_VIRTIO_GPU_KMS=3Dy
> # CONFIG_DRM_VKMS is not set
> # CONFIG_DRM_XE is not set
> CONFIG_DRM_PANEL_ORIENTATION_QUIRKS=3Dy
>=20
> #
> # Frame buffer Devices
> #
> CONFIG_FB=3Dy
> CONFIG_FB_MACMODES=3Dy
> # CONFIG_FB_CIRRUS is not set
> # CONFIG_FB_PM2 is not set
> # CONFIG_FB_CYBER2000 is not set
> CONFIG_FB_OF=3Dy
> # CONFIG_FB_CONTROL is not set
> # CONFIG_FB_PLATINUM is not set
> # CONFIG_FB_VALKYRIE is not set
> CONFIG_FB_CT65550=3Dy
> # CONFIG_FB_ASILIANT is not set
> # CONFIG_FB_IMSTT is not set
> # CONFIG_FB_UVESA is not set
> # CONFIG_FB_OPENCORES is not set
> # CONFIG_FB_S1D13XXX is not set
> # CONFIG_FB_NVIDIA is not set
> # CONFIG_FB_RIVA is not set
> # CONFIG_FB_I740 is not set
> # CONFIG_FB_RADEON is not set
> # CONFIG_FB_ATY128 is not set
> # CONFIG_FB_ATY is not set
> # CONFIG_FB_SAVAGE is not set
> # CONFIG_FB_SIS is not set
> # CONFIG_FB_NEOMAGIC is not set
> # CONFIG_FB_KYRO is not set
> # CONFIG_FB_3DFX is not set
> # CONFIG_FB_VOODOO1 is not set
> # CONFIG_FB_TRIDENT is not set
> # CONFIG_FB_PM3 is not set
> # CONFIG_FB_CARMINE is not set
> # CONFIG_FB_SMSCUFX is not set
> # CONFIG_FB_IBM_GXT4500 is not set
> # CONFIG_FB_VIRTUAL is not set
> # CONFIG_FB_METRONOME is not set
> # CONFIG_FB_MB862XX is not set
> # CONFIG_FB_SIMPLE is not set
> # CONFIG_FB_SM712 is not set
> CONFIG_FB_CORE=3Dy
> CONFIG_FB_NOTIFY=3Dy
> # CONFIG_FB_DEVICE is not set
> CONFIG_FB_CFB_FILLRECT=3Dy
> CONFIG_FB_CFB_COPYAREA=3Dy
> CONFIG_FB_CFB_IMAGEBLIT=3Dy
> CONFIG_FB_SYS_FILLRECT=3Dy
> CONFIG_FB_SYS_COPYAREA=3Dy
> CONFIG_FB_SYS_IMAGEBLIT=3Dy
> # CONFIG_FB_FOREIGN_ENDIAN is not set
> CONFIG_FB_SYSMEM_FOPS=3Dy
> CONFIG_FB_DEFERRED_IO=3Dy
> CONFIG_FB_IOMEM_FOPS=3Dy
> CONFIG_FB_IOMEM_HELPERS=3Dy
> CONFIG_FB_SYSMEM_HELPERS=3Dy
> CONFIG_FB_SYSMEM_HELPERS_DEFERRED=3Dy
> # CONFIG_FB_TILEBLITTING is not set
> # end of Frame buffer Devices
>=20
> #
> # Backlight & LCD device support
> #
> # CONFIG_LCD_CLASS_DEVICE is not set
> CONFIG_BACKLIGHT_CLASS_DEVICE=3Dm
> # CONFIG_BACKLIGHT_AW99706 is not set
> # CONFIG_BACKLIGHT_KTZ8866 is not set
> # CONFIG_BACKLIGHT_SY7758 is not set
> # CONFIG_BACKLIGHT_MAX25014 is not set
> # CONFIG_BACKLIGHT_QCOM_WLED is not set
> # CONFIG_BACKLIGHT_ADP8860 is not set
> # CONFIG_BACKLIGHT_ADP8870 is not set
> # CONFIG_BACKLIGHT_LM3509 is not set
> # CONFIG_BACKLIGHT_LM3639 is not set
> # CONFIG_BACKLIGHT_LV5207LP is not set
> # CONFIG_BACKLIGHT_BD6107 is not set
> # CONFIG_BACKLIGHT_ARCXCNN is not set
> # CONFIG_BACKLIGHT_LED is not set
> # end of Backlight & LCD device support
>=20
> CONFIG_HDMI=3Dy
>=20
> #
> # Console display driver support
> #
> CONFIG_DUMMY_CONSOLE=3Dy
> CONFIG_DUMMY_CONSOLE_COLUMNS=3D80
> CONFIG_DUMMY_CONSOLE_ROWS=3D25
> CONFIG_FRAMEBUFFER_CONSOLE=3Dy
> # CONFIG_FRAMEBUFFER_CONSOLE_LEGACY_ACCELERATION is not set
> CONFIG_FRAMEBUFFER_CONSOLE_DETECT_PRIMARY=3Dy
> # CONFIG_FRAMEBUFFER_CONSOLE_ROTATION is not set
> # CONFIG_FRAMEBUFFER_CONSOLE_DEFERRED_TAKEOVER is not set
> # end of Console display driver support
>=20
> # CONFIG_LOGO is not set
> # CONFIG_TRACE_GPU_MEM is not set
> # end of Graphics support
>=20
> # CONFIG_DRM_ACCEL is not set
> CONFIG_SOUND=3Dm
> CONFIG_SND=3Dm
> CONFIG_SND_TIMER=3Dm
> CONFIG_SND_PCM=3Dm
> CONFIG_SND_PCM_ELD=3Dy
> CONFIG_SND_HWDEP=3Dm
> CONFIG_SND_SEQ_DEVICE=3Dm
> CONFIG_SND_RAWMIDI=3Dm
> CONFIG_SND_CORE_TEST=3Dm
> CONFIG_SND_JACK=3Dy
> CONFIG_SND_JACK_INPUT_DEV=3Dy
> # CONFIG_SND_OSSEMUL is not set
> CONFIG_SND_PCM_TIMER=3Dy
> CONFIG_SND_HRTIMER=3Dm
> CONFIG_SND_DYNAMIC_MINORS=3Dy
> CONFIG_SND_MAX_CARDS=3D6
> # CONFIG_SND_SUPPORT_OLD_API is not set
> CONFIG_SND_PROC_FS=3Dy
> CONFIG_SND_VERBOSE_PROCFS=3Dy
> # CONFIG_SND_CTL_FAST_LOOKUP is not set
> # CONFIG_SND_DEBUG is not set
> CONFIG_SND_CTL_INPUT_VALIDATION=3Dy
> # CONFIG_SND_UTIMER is not set
> CONFIG_SND_VMASTER=3Dy
> CONFIG_SND_SEQUENCER=3Dm
> # CONFIG_SND_SEQ_DUMMY is not set
> CONFIG_SND_SEQ_HRTIMER_DEFAULT=3Dy
> CONFIG_SND_SEQ_MIDI_EVENT=3Dm
> CONFIG_SND_SEQ_MIDI=3Dm
> CONFIG_SND_SEQ_VIRMIDI=3Dm
> # CONFIG_SND_SEQ_UMP is not set
> CONFIG_SND_DRIVERS=3Dy
> # CONFIG_SND_DUMMY is not set
> CONFIG_SND_ALOOP=3Dm
> # CONFIG_SND_PCMTEST is not set
> CONFIG_SND_VIRMIDI=3Dm
> # CONFIG_SND_MTPAV is not set
> # CONFIG_SND_SERIAL_U16550 is not set
> # CONFIG_SND_MPU401 is not set
> CONFIG_SND_PCI=3Dy
> # CONFIG_SND_AD1889 is not set
> # CONFIG_SND_ALS300 is not set
> # CONFIG_SND_ALS4000 is not set
> # CONFIG_SND_ALI5451 is not set
> # CONFIG_SND_ATIIXP is not set
> # CONFIG_SND_ATIIXP_MODEM is not set
> # CONFIG_SND_AU8810 is not set
> # CONFIG_SND_AU8820 is not set
> # CONFIG_SND_AU8830 is not set
> # CONFIG_SND_AW2 is not set
> # CONFIG_SND_AZT3328 is not set
> # CONFIG_SND_BT87X is not set
> # CONFIG_SND_CA0106 is not set
> # CONFIG_SND_CMIPCI is not set
> # CONFIG_SND_OXYGEN is not set
> # CONFIG_SND_CS4281 is not set
> # CONFIG_SND_CS46XX is not set
> # CONFIG_SND_CTXFI is not set
> # CONFIG_SND_DARLA20 is not set
> # CONFIG_SND_GINA20 is not set
> # CONFIG_SND_LAYLA20 is not set
> # CONFIG_SND_DARLA24 is not set
> # CONFIG_SND_GINA24 is not set
> # CONFIG_SND_LAYLA24 is not set
> # CONFIG_SND_MONA is not set
> # CONFIG_SND_MIA is not set
> # CONFIG_SND_ECHO3G is not set
> # CONFIG_SND_INDIGO is not set
> # CONFIG_SND_INDIGOIO is not set
> # CONFIG_SND_INDIGODJ is not set
> # CONFIG_SND_INDIGOIOX is not set
> # CONFIG_SND_INDIGODJX is not set
> # CONFIG_SND_EMU10K1 is not set
> # CONFIG_SND_EMU10K1X is not set
> # CONFIG_SND_ENS1370 is not set
> # CONFIG_SND_ENS1371 is not set
> # CONFIG_SND_ES1938 is not set
> # CONFIG_SND_ES1968 is not set
> # CONFIG_SND_FM801 is not set
> # CONFIG_SND_HDSP is not set
> # CONFIG_SND_HDSPM is not set
> # CONFIG_SND_ICE1712 is not set
> # CONFIG_SND_ICE1724 is not set
> # CONFIG_SND_INTEL8X0 is not set
> # CONFIG_SND_INTEL8X0M is not set
> # CONFIG_SND_KORG1212 is not set
> # CONFIG_SND_LOLA is not set
> # CONFIG_SND_LX6464ES is not set
> # CONFIG_SND_MAESTRO3 is not set
> # CONFIG_SND_MIXART is not set
> # CONFIG_SND_NM256 is not set
> # CONFIG_SND_PCXHR is not set
> # CONFIG_SND_RIPTIDE is not set
> # CONFIG_SND_RME32 is not set
> # CONFIG_SND_RME96 is not set
> # CONFIG_SND_RME9652 is not set
> # CONFIG_SND_SE6X is not set
> # CONFIG_SND_SONICVIBES is not set
> # CONFIG_SND_TRIDENT is not set
> # CONFIG_SND_VIA82XX is not set
> # CONFIG_SND_VIA82XX_MODEM is not set
> # CONFIG_SND_VIRTUOSO is not set
> # CONFIG_SND_VX222 is not set
> # CONFIG_SND_YMFPCI is not set
>=20
> #
> # HD-Audio
> #
> CONFIG_SND_HDA=3Dm
> CONFIG_SND_HDA_HWDEP=3Dy
> CONFIG_SND_HDA_RECONFIG=3Dy
> # CONFIG_SND_HDA_INPUT_BEEP is not set
> # CONFIG_SND_HDA_PATCH_LOADER is not set
> CONFIG_SND_HDA_POWER_SAVE_DEFAULT=3D0
> # CONFIG_SND_HDA_CTL_DEV_ID is not set
> CONFIG_SND_HDA_PREALLOC_SIZE=3D2048
> CONFIG_SND_HDA_INTEL=3Dm
> # CONFIG_SND_HDA_CODEC_ANALOG is not set
> # CONFIG_SND_HDA_CODEC_SIGMATEL is not set
> # CONFIG_SND_HDA_CODEC_VIA is not set
> # CONFIG_SND_HDA_CODEC_CONEXANT is not set
> # CONFIG_SND_HDA_CODEC_SENARYTECH is not set
> # CONFIG_SND_HDA_CODEC_CA0110 is not set
> # CONFIG_SND_HDA_CODEC_CA0132 is not set
> # CONFIG_SND_HDA_CODEC_CMEDIA is not set
> # CONFIG_SND_HDA_CODEC_CM9825 is not set
> # CONFIG_SND_HDA_CODEC_SI3054 is not set
> # CONFIG_SND_HDA_GENERIC is not set
> # CONFIG_SND_HDA_CODEC_REALTEK is not set
> # CONFIG_SND_HDA_CODEC_CIRRUS is not set
> CONFIG_SND_HDA_CODEC_HDMI=3Dm
> CONFIG_SND_HDA_CODEC_HDMI_GENERIC=3Dm
> CONFIG_SND_HDA_CODEC_HDMI_SIMPLE=3Dm
> # CONFIG_SND_HDA_CODEC_HDMI_INTEL is not set
> CONFIG_SND_HDA_CODEC_HDMI_ATI=3Dm
> # CONFIG_SND_HDA_CODEC_HDMI_NVIDIA is not set
> CONFIG_SND_HDA_CODEC_HDMI_NVIDIA_MCP=3Dm
> # CONFIG_SND_HDA_CODEC_HDMI_TEGRA is not set
> # CONFIG_SND_HDA_CIRRUS_SCODEC is not set
> CONFIG_SND_HDA_CORE=3Dm
> CONFIG_SND_HDA_COMPONENT=3Dy
> CONFIG_SND_INTEL_DSP_CONFIG=3Dm
> # end of HD-Audio
>=20
> # CONFIG_SND_PPC is not set
> CONFIG_SND_AOA=3Dm
> CONFIG_SND_AOA_FABRIC_LAYOUT=3Dm
> CONFIG_SND_AOA_ONYX=3Dm
> CONFIG_SND_AOA_TAS=3Dm
> CONFIG_SND_AOA_TOONIE=3Dm
> CONFIG_SND_AOA_SOUNDBUS=3Dm
> CONFIG_SND_AOA_SOUNDBUS_I2S=3Dm
> # CONFIG_SND_USB is not set
> CONFIG_SND_FIREWIRE=3Dy
> CONFIG_SND_FIREWIRE_LIB=3Dm
> # CONFIG_SND_DICE is not set
> # CONFIG_SND_OXFW is not set
> CONFIG_SND_ISIGHT=3Dm
> # CONFIG_SND_FIREWORKS is not set
> # CONFIG_SND_BEBOB is not set
> # CONFIG_SND_FIREWIRE_DIGI00X is not set
> # CONFIG_SND_FIREWIRE_TASCAM is not set
> # CONFIG_SND_FIREWIRE_MOTU is not set
> # CONFIG_SND_FIREFACE is not set
> # CONFIG_SND_PCMCIA is not set
> # CONFIG_SND_SOC is not set
> # CONFIG_SND_VIRTIO is not set
> CONFIG_HID_SUPPORT=3Dy
> CONFIG_HID=3Dy
> CONFIG_HID_BATTERY_STRENGTH=3Dy
> CONFIG_HIDRAW=3Dy
> CONFIG_UHID=3Dm
> CONFIG_HID_GENERIC=3Dy
> # CONFIG_HID_HAPTIC is not set
>=20
> #
> # Special HID drivers
> #
> # CONFIG_HID_A4TECH is not set
> # CONFIG_HID_ACCUTOUCH is not set
> # CONFIG_HID_ACRUX is not set
> CONFIG_HID_APPLE=3Dy
> # CONFIG_HID_APPLEIR is not set
> # CONFIG_HID_ASUS is not set
> # CONFIG_HID_AUREAL is not set
> # CONFIG_HID_BELKIN is not set
> # CONFIG_HID_BETOP_FF is not set
> # CONFIG_HID_BIGBEN_FF is not set
> # CONFIG_HID_CHERRY is not set
> # CONFIG_HID_CHICONY is not set
> # CONFIG_HID_CORSAIR is not set
> # CONFIG_HID_COUGAR is not set
> # CONFIG_HID_MACALLY is not set
> # CONFIG_HID_PRODIKEYS is not set
> # CONFIG_HID_CMEDIA is not set
> # CONFIG_HID_CREATIVE_SB0540 is not set
> # CONFIG_HID_CYPRESS is not set
> # CONFIG_HID_DRAGONRISE is not set
> # CONFIG_HID_EMS_FF is not set
> # CONFIG_HID_ELAN is not set
> # CONFIG_HID_ELECOM is not set
> # CONFIG_HID_ELO is not set
> # CONFIG_HID_EVISION is not set
> # CONFIG_HID_EZKEY is not set
> # CONFIG_HID_FT260 is not set
> # CONFIG_HID_GEMBIRD is not set
> # CONFIG_HID_GFRM is not set
> # CONFIG_HID_GLORIOUS is not set
> # CONFIG_HID_HOLTEK is not set
> # CONFIG_HID_HYPERX is not set
> # CONFIG_HID_GOOGLE_STADIA_FF is not set
> # CONFIG_HID_VIVALDI is not set
> # CONFIG_HID_GT683R is not set
> # CONFIG_HID_MSI is not set
> # CONFIG_HID_KEYTOUCH is not set
> # CONFIG_HID_KYE is not set
> CONFIG_HID_UCLOGIC=3Dm
> # CONFIG_HID_WALTOP is not set
> # CONFIG_HID_VIEWSONIC is not set
> # CONFIG_HID_VRC2 is not set
> # CONFIG_HID_XIAOMI is not set
> # CONFIG_HID_GYRATION is not set
> # CONFIG_HID_ICADE is not set
> # CONFIG_HID_ITE is not set
> # CONFIG_HID_JABRA is not set
> # CONFIG_HID_TWINHAN is not set
> # CONFIG_HID_KENSINGTON is not set
> # CONFIG_HID_LCPOWER is not set
> # CONFIG_HID_LED is not set
> # CONFIG_HID_LENOVO is not set
> # CONFIG_HID_LETSKETCH is not set
> CONFIG_HID_MAGICMOUSE=3Dy
> # CONFIG_HID_MALTRON is not set
> # CONFIG_HID_MAYFLASH is not set
> # CONFIG_HID_MEGAWORLD_FF is not set
> # CONFIG_HID_RAKK is not set
> # CONFIG_HID_REDRAGON is not set
> CONFIG_HID_MICROSOFT=3Dm
> # CONFIG_HID_MONTEREY is not set
> # CONFIG_HID_MULTITOUCH is not set
> # CONFIG_HID_NINTENDO is not set
> # CONFIG_HID_NTI is not set
> # CONFIG_HID_NTRIG is not set
> # CONFIG_HID_NVIDIA_SHIELD is not set
> # CONFIG_HID_ORTEK is not set
> # CONFIG_HID_PANTHERLORD is not set
> # CONFIG_HID_PENMOUNT is not set
> # CONFIG_HID_PETALYNX is not set
> # CONFIG_HID_PICOLCD is not set
> # CONFIG_HID_PLANTRONICS is not set
> # CONFIG_HID_PXRC is not set
> # CONFIG_HID_RAPOO is not set
> # CONFIG_HID_RAZER is not set
> # CONFIG_HID_PRIMAX is not set
> # CONFIG_HID_RETRODE is not set
> CONFIG_HID_ROCCAT=3Dm
> # CONFIG_HID_SAITEK is not set
> # CONFIG_HID_SAMSUNG is not set
> # CONFIG_HID_SEMITEK is not set
> # CONFIG_HID_SIGMAMICRO is not set
> CONFIG_HID_SONY=3Dm
> # CONFIG_SONY_FF is not set
> # CONFIG_HID_SPEEDLINK is not set
> # CONFIG_HID_STEAM is not set
> # CONFIG_HID_STEELSERIES is not set
> # CONFIG_HID_SUNPLUS is not set
> # CONFIG_HID_RMI is not set
> # CONFIG_HID_GREENASIA is not set
> # CONFIG_HID_SMARTJOYPLUS is not set
> # CONFIG_HID_TIVO is not set
> # CONFIG_HID_TOPSEED is not set
> # CONFIG_HID_TOPRE is not set
> # CONFIG_HID_THINGM is not set
> # CONFIG_HID_THRUSTMASTER is not set
> # CONFIG_HID_UDRAW_PS3 is not set
> # CONFIG_HID_U2FZERO is not set
> # CONFIG_HID_PULSAR is not set
> # CONFIG_HID_WACOM is not set
> # CONFIG_HID_WIIMOTE is not set
> # CONFIG_HID_WINWING is not set
> # CONFIG_HID_XINMO is not set
> # CONFIG_HID_ZEROPLUS is not set
> # CONFIG_HID_ZYDACRON is not set
> # CONFIG_HID_SENSOR_HUB is not set
> # CONFIG_HID_ALPS is not set
> # CONFIG_HID_MCP2221 is not set
> CONFIG_HID_KUNIT_TEST=3Dm
> # CONFIG_HID_HUAWEI is not set
> # end of Special HID drivers
>=20
> #
> # HID-BPF support
> #
> # end of HID-BPF support
>=20
> # CONFIG_I2C_HID is not set
>=20
> #
> # USB HID support
> #
> CONFIG_USB_HID=3Dy
> # CONFIG_HID_PID is not set
> CONFIG_USB_HIDDEV=3Dy
> # end of USB HID support
>=20
> CONFIG_USB_OHCI_BIG_ENDIAN_DESC=3Dy
> CONFIG_USB_OHCI_BIG_ENDIAN_MMIO=3Dy
> CONFIG_USB_OHCI_LITTLE_ENDIAN=3Dy
> CONFIG_USB_SUPPORT=3Dy
> CONFIG_USB_COMMON=3Dy
> # CONFIG_USB_LED_TRIG is not set
> # CONFIG_USB_ULPI_BUS is not set
> CONFIG_USB_ARCH_HAS_HCD=3Dy
> CONFIG_USB=3Dy
> CONFIG_USB_PCI=3Dy
> # CONFIG_USB_PCI_AMD is not set
> CONFIG_USB_ANNOUNCE_NEW_DEVICES=3Dy
>=20
> #
> # Miscellaneous USB options
> #
> CONFIG_USB_DEFAULT_PERSIST=3Dy
> # CONFIG_USB_FEW_INIT_RETRIES is not set
> # CONFIG_USB_DYNAMIC_MINORS is not set
> # CONFIG_USB_OTG is not set
> # CONFIG_USB_OTG_PRODUCTLIST is not set
> # CONFIG_USB_OTG_DISABLE_EXTERNAL_HUB is not set
> # CONFIG_USB_LEDS_TRIGGER_USBPORT is not set
> CONFIG_USB_AUTOSUSPEND_DELAY=3D2
> CONFIG_USB_DEFAULT_AUTHORIZATION_MODE=3D1
> CONFIG_USB_MON=3Dm
>=20
> #
> # USB Host Controller Drivers
> #
> # CONFIG_USB_C67X00_HCD is not set
> # CONFIG_USB_XHCI_HCD is not set
> CONFIG_USB_EHCI_HCD=3Dy
> CONFIG_USB_EHCI_ROOT_HUB_TT=3Dy
> CONFIG_USB_EHCI_TT_NEWSCHED=3Dy
> CONFIG_USB_EHCI_PCI=3Dy
> # CONFIG_XPS_USB_HCD_XILINX is not set
> # CONFIG_USB_EHCI_FSL is not set
> CONFIG_USB_EHCI_HCD_PPC_OF=3Dy
> # CONFIG_USB_EHCI_HCD_PLATFORM is not set
> # CONFIG_USB_OXU210HP_HCD is not set
> # CONFIG_USB_ISP116X_HCD is not set
> CONFIG_USB_OHCI_HCD=3Dy
> CONFIG_USB_OHCI_HCD_PPC_OF_BE=3Dy
> # CONFIG_USB_OHCI_HCD_PPC_OF_LE is not set
> CONFIG_USB_OHCI_HCD_PPC_OF=3Dy
> CONFIG_USB_OHCI_HCD_PCI=3Dm
> # CONFIG_USB_OHCI_HCD_PLATFORM is not set
> # CONFIG_USB_UHCI_HCD is not set
> # CONFIG_USB_SL811_HCD is not set
> # CONFIG_USB_R8A66597_HCD is not set
> # CONFIG_USB_HCD_SSB is not set
> # CONFIG_USB_HCD_TEST_MODE is not set
>=20
> #
> # USB Device Class drivers
> #
> # CONFIG_USB_ACM is not set
> CONFIG_USB_PRINTER=3Dm
> # CONFIG_USB_WDM is not set
> # CONFIG_USB_TMC is not set
>=20
> #
> # NOTE: USB_STORAGE depends on SCSI but BLK_DEV_SD may also be needed; se=
e USB_STORAGE Help for more info
> #
> CONFIG_USB_STORAGE=3Dm
> # CONFIG_USB_STORAGE_DEBUG is not set
> # CONFIG_USB_STORAGE_REALTEK is not set
> # CONFIG_USB_STORAGE_DATAFAB is not set
> # CONFIG_USB_STORAGE_FREECOM is not set
> # CONFIG_USB_STORAGE_ISD200 is not set
> # CONFIG_USB_STORAGE_USBAT is not set
> # CONFIG_USB_STORAGE_SDDR09 is not set
> # CONFIG_USB_STORAGE_SDDR55 is not set
> # CONFIG_USB_STORAGE_JUMPSHOT is not set
> # CONFIG_USB_STORAGE_ALAUDA is not set
> # CONFIG_USB_STORAGE_ONETOUCH is not set
> # CONFIG_USB_STORAGE_KARMA is not set
> # CONFIG_USB_STORAGE_CYPRESS_ATACB is not set
> # CONFIG_USB_STORAGE_ENE_UB6250 is not set
> CONFIG_USB_UAS=3Dm
>=20
> #
> # USB Imaging devices
> #
> # CONFIG_USB_MDC800 is not set
> # CONFIG_USB_MICROTEK is not set
> # CONFIG_USBIP_CORE is not set
>=20
> #
> # USB dual-mode controller drivers
> #
> # CONFIG_USB_CDNS_SUPPORT is not set
> # CONFIG_USB_MUSB_HDRC is not set
> # CONFIG_USB_DWC3 is not set
> # CONFIG_USB_DWC2 is not set
> # CONFIG_USB_CHIPIDEA is not set
> # CONFIG_USB_ISP1760 is not set
>=20
> #
> # USB port drivers
> #
> CONFIG_USB_SERIAL=3Dm
> # CONFIG_USB_SERIAL_GENERIC is not set
> # CONFIG_USB_SERIAL_SIMPLE is not set
> # CONFIG_USB_SERIAL_AIRCABLE is not set
> # CONFIG_USB_SERIAL_ARK3116 is not set
> # CONFIG_USB_SERIAL_BELKIN is not set
> # CONFIG_USB_SERIAL_CH341 is not set
> # CONFIG_USB_SERIAL_WHITEHEAT is not set
> # CONFIG_USB_SERIAL_DIGI_ACCELEPORT is not set
> # CONFIG_USB_SERIAL_CP210X is not set
> # CONFIG_USB_SERIAL_CYPRESS_M8 is not set
> # CONFIG_USB_SERIAL_EMPEG is not set
> CONFIG_USB_SERIAL_FTDI_SIO=3Dm
> # CONFIG_USB_SERIAL_VISOR is not set
> # CONFIG_USB_SERIAL_IPAQ is not set
> # CONFIG_USB_SERIAL_IR is not set
> # CONFIG_USB_SERIAL_EDGEPORT is not set
> # CONFIG_USB_SERIAL_EDGEPORT_TI is not set
> # CONFIG_USB_SERIAL_F81232 is not set
> # CONFIG_USB_SERIAL_F8153X is not set
> # CONFIG_USB_SERIAL_GARMIN is not set
> # CONFIG_USB_SERIAL_IPW is not set
> # CONFIG_USB_SERIAL_IUU is not set
> # CONFIG_USB_SERIAL_KEYSPAN_PDA is not set
> # CONFIG_USB_SERIAL_KEYSPAN is not set
> # CONFIG_USB_SERIAL_KLSI is not set
> # CONFIG_USB_SERIAL_KOBIL_SCT is not set
> # CONFIG_USB_SERIAL_MCT_U232 is not set
> # CONFIG_USB_SERIAL_METRO is not set
> # CONFIG_USB_SERIAL_MOS7720 is not set
> # CONFIG_USB_SERIAL_MOS7840 is not set
> # CONFIG_USB_SERIAL_MXUPORT is not set
> # CONFIG_USB_SERIAL_NAVMAN is not set
> # CONFIG_USB_SERIAL_PL2303 is not set
> # CONFIG_USB_SERIAL_OTI6858 is not set
> # CONFIG_USB_SERIAL_QCAUX is not set
> # CONFIG_USB_SERIAL_QUALCOMM is not set
> # CONFIG_USB_SERIAL_SPCP8X5 is not set
> # CONFIG_USB_SERIAL_SAFE is not set
> # CONFIG_USB_SERIAL_SIERRAWIRELESS is not set
> # CONFIG_USB_SERIAL_SYMBOL is not set
> # CONFIG_USB_SERIAL_TI is not set
> # CONFIG_USB_SERIAL_CYBERJACK is not set
> # CONFIG_USB_SERIAL_OPTION is not set
> # CONFIG_USB_SERIAL_OMNINET is not set
> # CONFIG_USB_SERIAL_OPTICON is not set
> # CONFIG_USB_SERIAL_XSENS_MT is not set
> # CONFIG_USB_SERIAL_WISHBONE is not set
> # CONFIG_USB_SERIAL_SSU100 is not set
> # CONFIG_USB_SERIAL_QT2 is not set
> # CONFIG_USB_SERIAL_UPD78F0730 is not set
> # CONFIG_USB_SERIAL_XR is not set
> # CONFIG_USB_SERIAL_DEBUG is not set
>=20
> #
> # USB Miscellaneous drivers
> #
> # CONFIG_USB_EMI62 is not set
> # CONFIG_USB_EMI26 is not set
> # CONFIG_USB_ADUTUX is not set
> # CONFIG_USB_SEVSEG is not set
> # CONFIG_USB_LEGOTOWER is not set
> # CONFIG_USB_LCD is not set
> # CONFIG_USB_CYPRESS_CY7C63 is not set
> # CONFIG_USB_CYTHERM is not set
> # CONFIG_USB_IDMOUSE is not set
> CONFIG_USB_APPLEDISPLAY=3Dm
> # CONFIG_APPLE_MFI_FASTCHARGE is not set
> # CONFIG_USB_SISUSBVGA is not set
> # CONFIG_USB_LD is not set
> # CONFIG_USB_TRANCEVIBRATOR is not set
> # CONFIG_USB_IOWARRIOR is not set
> # CONFIG_USB_TEST is not set
> # CONFIG_USB_EHSET_TEST_FIXTURE is not set
> CONFIG_USB_ISIGHTFW=3Dm
> # CONFIG_USB_YUREX is not set
> # CONFIG_USB_EZUSB_FX2 is not set
> # CONFIG_USB_HUB_USB251XB is not set
> # CONFIG_USB_HSIC_USB3503 is not set
> # CONFIG_USB_HSIC_USB4604 is not set
> # CONFIG_USB_LINK_LAYER_TEST is not set
> # CONFIG_USB_CHAOSKEY is not set
> # CONFIG_USB_ONBOARD_DEV is not set
>=20
> #
> # USB Physical Layer drivers
> #
> # CONFIG_NOP_USB_XCEIV is not set
> # CONFIG_USB_ISP1301 is not set
> # end of USB Physical Layer drivers
>=20
> # CONFIG_USB_GADGET is not set
> # CONFIG_TYPEC is not set
> # CONFIG_USB_ROLE_SWITCH is not set
> # CONFIG_MMC is not set
> # CONFIG_SCSI_UFSHCD is not set
> # CONFIG_MEMSTICK is not set
> CONFIG_NEW_LEDS=3Dy
> CONFIG_LEDS_CLASS=3Dy
> # CONFIG_LEDS_CLASS_FLASH is not set
> # CONFIG_LEDS_CLASS_MULTICOLOR is not set
> CONFIG_LEDS_BRIGHTNESS_HW_CHANGED=3Dy
> CONFIG_LEDS_KUNIT_TEST=3Dm
>=20
> #
> # LED drivers
> #
> # CONFIG_LEDS_AN30259A is not set
> # CONFIG_LEDS_OSRAM_AMS_AS3668 is not set
> # CONFIG_LEDS_AW200XX is not set
> # CONFIG_LEDS_AW2013 is not set
> # CONFIG_LEDS_BCM6328 is not set
> # CONFIG_LEDS_BCM6358 is not set
> # CONFIG_LEDS_LM3530 is not set
> # CONFIG_LEDS_LM3532 is not set
> # CONFIG_LEDS_LM3642 is not set
> # CONFIG_LEDS_LM3692X is not set
> # CONFIG_LEDS_PCA9532 is not set
> # CONFIG_LEDS_LP3944 is not set
> # CONFIG_LEDS_LP8860 is not set
> # CONFIG_LEDS_LP8864 is not set
> # CONFIG_LEDS_PCA955X is not set
> # CONFIG_LEDS_PCA963X is not set
> # CONFIG_LEDS_PCA995X is not set
> # CONFIG_LEDS_BD2606MVV is not set
> # CONFIG_LEDS_BD2802 is not set
> # CONFIG_LEDS_TCA6507 is not set
> # CONFIG_LEDS_TLC591XX is not set
> # CONFIG_LEDS_LM355x is not set
> # CONFIG_LEDS_IS31FL319X is not set
> # CONFIG_LEDS_IS31FL32XX is not set
>=20
> #
> # LED driver for blink(1) USB RGB LED is under Special HID drivers (HID_T=
HINGM)
> #
> # CONFIG_LEDS_BLINKM is not set
> # CONFIG_LEDS_MLXREG is not set
> # CONFIG_LEDS_USER is not set
> # CONFIG_LEDS_LM3697 is not set
> # CONFIG_LEDS_ST1202 is not set
> # CONFIG_LEDS_LTC3220 is not set
> # CONFIG_LEDS_LTC3208 is not set
>=20
> #
> # Flash and Torch LED drivers
> #
>=20
> #
> # RGB LED drivers
> #
>=20
> #
> # LED Triggers
> #
> CONFIG_LEDS_TRIGGERS=3Dy
> # CONFIG_LEDS_TRIGGERS_HW_CHANGED is not set
> # CONFIG_LEDS_TRIGGER_TIMER is not set
> # CONFIG_LEDS_TRIGGER_ONESHOT is not set
> CONFIG_LEDS_TRIGGER_DISK=3Dy
> # CONFIG_LEDS_TRIGGER_HEARTBEAT is not set
> # CONFIG_LEDS_TRIGGER_BACKLIGHT is not set
> # CONFIG_LEDS_TRIGGER_CPU is not set
> # CONFIG_LEDS_TRIGGER_ACTIVITY is not set
> CONFIG_LEDS_TRIGGER_DEFAULT_ON=3Dy
>=20
> #
> # iptables trigger is under Netfilter config (LED target)
> #
> # CONFIG_LEDS_TRIGGER_TRANSIENT is not set
> # CONFIG_LEDS_TRIGGER_CAMERA is not set
> CONFIG_LEDS_TRIGGER_PANIC=3Dy
> # CONFIG_LEDS_TRIGGER_NETDEV is not set
> # CONFIG_LEDS_TRIGGER_PATTERN is not set
> # CONFIG_LEDS_TRIGGER_TTY is not set
> # CONFIG_LEDS_TRIGGER_INPUT_EVENTS is not set
>=20
> #
> # Simatic LED drivers
> #
> # CONFIG_ACCESSIBILITY is not set
> # CONFIG_INFINIBAND is not set
> CONFIG_EDAC_ATOMIC_SCRUB=3Dy
> CONFIG_EDAC_SUPPORT=3Dy
> CONFIG_RTC_LIB=3Dy
> CONFIG_RTC_CLASS=3Dy
> # CONFIG_RTC_HCTOSYS is not set
> CONFIG_RTC_SYSTOHC=3Dy
> CONFIG_RTC_SYSTOHC_DEVICE=3D"rtc0"
> # CONFIG_RTC_DEBUG is not set
> CONFIG_RTC_LIB_KUNIT_TEST=3Dm
> CONFIG_RTC_NVMEM=3Dy
>=20
> #
> # RTC interfaces
> #
> CONFIG_RTC_INTF_SYSFS=3Dy
> CONFIG_RTC_INTF_PROC=3Dy
> CONFIG_RTC_INTF_DEV=3Dy
> # CONFIG_RTC_INTF_DEV_UIE_EMUL is not set
> # CONFIG_RTC_DRV_TEST is not set
>=20
> #
> # I2C RTC drivers
> #
> # CONFIG_RTC_DRV_ABB5ZES3 is not set
> # CONFIG_RTC_DRV_ABEOZ9 is not set
> # CONFIG_RTC_DRV_DS1307 is not set
> # CONFIG_RTC_DRV_DS1374 is not set
> # CONFIG_RTC_DRV_DS1672 is not set
> # CONFIG_RTC_DRV_HYM8563 is not set
> # CONFIG_RTC_DRV_MAX6900 is not set
> # CONFIG_RTC_DRV_NCT3018Y is not set
> # CONFIG_RTC_DRV_RS5C372 is not set
> # CONFIG_RTC_DRV_ISL1208 is not set
> # CONFIG_RTC_DRV_ISL12022 is not set
> # CONFIG_RTC_DRV_ISL12026 is not set
> # CONFIG_RTC_DRV_X1205 is not set
> # CONFIG_RTC_DRV_PCF8523 is not set
> # CONFIG_RTC_DRV_PCF85363 is not set
> # CONFIG_RTC_DRV_PCF8563 is not set
> # CONFIG_RTC_DRV_PCF8583 is not set
> # CONFIG_RTC_DRV_M41T80 is not set
> # CONFIG_RTC_DRV_BQ32K is not set
> # CONFIG_RTC_DRV_S35390A is not set
> # CONFIG_RTC_DRV_FM3130 is not set
> # CONFIG_RTC_DRV_RX8010 is not set
> # CONFIG_RTC_DRV_RX8111 is not set
> # CONFIG_RTC_DRV_RX8581 is not set
> # CONFIG_RTC_DRV_RX8025 is not set
> # CONFIG_RTC_DRV_EM3027 is not set
> # CONFIG_RTC_DRV_RV3028 is not set
> # CONFIG_RTC_DRV_RV3032 is not set
> # CONFIG_RTC_DRV_RV8803 is not set
> # CONFIG_RTC_DRV_SD2405AL is not set
> # CONFIG_RTC_DRV_SD3078 is not set
>=20
> #
> # SPI RTC drivers
> #
> CONFIG_RTC_I2C_AND_SPI=3Dy
>=20
> #
> # SPI and I2C RTC drivers
> #
> # CONFIG_RTC_DRV_ABX80X is not set
> # CONFIG_RTC_DRV_DS3232 is not set
> # CONFIG_RTC_DRV_PCF2127 is not set
> # CONFIG_RTC_DRV_PCF85063 is not set
> # CONFIG_RTC_DRV_RV3029C2 is not set
> # CONFIG_RTC_DRV_RX6110 is not set
>=20
> #
> # Platform RTC drivers
> #
> # CONFIG_RTC_DRV_CMOS is not set
> # CONFIG_RTC_DRV_DS1286 is not set
> # CONFIG_RTC_DRV_DS1511 is not set
> # CONFIG_RTC_DRV_DS1553 is not set
> # CONFIG_RTC_DRV_DS1685_FAMILY is not set
> # CONFIG_RTC_DRV_DS1742 is not set
> # CONFIG_RTC_DRV_DS2404 is not set
> # CONFIG_RTC_DRV_STK17TA8 is not set
> # CONFIG_RTC_DRV_M48T86 is not set
> # CONFIG_RTC_DRV_M48T35 is not set
> # CONFIG_RTC_DRV_M48T59 is not set
> # CONFIG_RTC_DRV_MSM6242 is not set
> # CONFIG_RTC_DRV_RP5C01 is not set
> # CONFIG_RTC_DRV_ZYNQMP is not set
>=20
> #
> # on-CPU RTC drivers
> #
> CONFIG_RTC_DRV_GENERIC=3Dy
> # CONFIG_RTC_DRV_CADENCE is not set
> # CONFIG_RTC_DRV_FTRTC010 is not set
> # CONFIG_RTC_DRV_R7301 is not set
> # CONFIG_RTC_DRV_GOLDFISH is not set
>=20
> #
> # HID Sensor RTC drivers
> #
> # CONFIG_DMADEVICES is not set
>=20
> #
> # DMABUF options
> #
> CONFIG_SYNC_FILE=3Dy
> # CONFIG_SW_SYNC is not set
> CONFIG_UDMABUF=3Dy
> CONFIG_DMABUF_DEBUG=3Dy
> CONFIG_DMABUF_KUNIT_TEST=3Dm
> CONFIG_DMABUF_HEAPS=3Dy
> CONFIG_DMABUF_HEAPS_SYSTEM=3Dy
> # end of DMABUF options
>=20
> # CONFIG_UIO is not set
> # CONFIG_VFIO is not set
> CONFIG_VIRT_DRIVERS=3Dy
> # CONFIG_VMGENID is not set
> CONFIG_VIRTIO_ANCHOR=3Dy
> CONFIG_VIRTIO=3Dy
> CONFIG_VIRTIO_PCI_LIB=3Dy
> CONFIG_VIRTIO_PCI_LIB_LEGACY=3Dy
> CONFIG_VIRTIO_MENU=3Dy
> CONFIG_VIRTIO_PCI=3Dy
> CONFIG_VIRTIO_PCI_LEGACY=3Dy
> # CONFIG_VIRTIO_BALLOON is not set
> # CONFIG_VIRTIO_INPUT is not set
> # CONFIG_VIRTIO_MMIO is not set
> CONFIG_VIRTIO_DMA_SHARED_BUFFER=3Dm
> # CONFIG_VIRTIO_DEBUG is not set
> CONFIG_VIRTIO_RTC=3Dm
>=20
> #
> # Enable PTP_1588_CLOCK in order to enable VIRTIO_RTC_PTP.
> #
> CONFIG_VIRTIO_RTC_CLASS=3Dy
> # CONFIG_VDPA is not set
> CONFIG_VHOST_IOTLB=3Dm
> CONFIG_VHOST_TASK=3Dy
> CONFIG_VHOST=3Dm
> CONFIG_VHOST_MENU=3Dy
> CONFIG_VHOST_NET=3Dm
> # CONFIG_VHOST_VSOCK is not set
> # CONFIG_VHOST_CROSS_ENDIAN_LEGACY is not set
> CONFIG_VHOST_ENABLE_FORK_OWNER_CONTROL=3Dy
>=20
> #
> # Microsoft Hyper-V guest support
> #
> # end of Microsoft Hyper-V guest support
>=20
> # CONFIG_GREYBUS is not set
> # CONFIG_COMEDI is not set
> # CONFIG_GPIB is not set
> # CONFIG_STAGING is not set
> # CONFIG_GOLDFISH is not set
> # CONFIG_COMMON_CLK is not set
> # CONFIG_HWSPINLOCK is not set
>=20
> #
> # Clock Source drivers
> #
> # end of Clock Source drivers
>=20
> # CONFIG_MAILBOX is not set
> CONFIG_IOMMU_SUPPORT=3Dy
>=20
> #
> # Generic IOMMU Pagetable Support
> #
> # end of Generic IOMMU Pagetable Support
>=20
> # CONFIG_IOMMU_DEBUGFS is not set
> # CONFIG_IOMMUFD is not set
>=20
> #
> # Remoteproc drivers
> #
> # CONFIG_REMOTEPROC is not set
> # end of Remoteproc drivers
>=20
> #
> # Rpmsg drivers
> #
> # CONFIG_RPMSG_VIRTIO is not set
> # end of Rpmsg drivers
>=20
> #
> # SOC (System On Chip) specific Drivers
> #
>=20
> #
> # Amlogic SoC drivers
> #
> # end of Amlogic SoC drivers
>=20
> #
> # Broadcom SoC drivers
> #
> # end of Broadcom SoC drivers
>=20
> #
> # NXP/Freescale QorIQ SoC drivers
> #
> # CONFIG_QUICC_ENGINE is not set
> # end of NXP/Freescale QorIQ SoC drivers
>=20
> #
> # fujitsu SoC drivers
> #
> # end of fujitsu SoC drivers
>=20
> #
> # i.MX SoC drivers
> #
> # end of i.MX SoC drivers
>=20
> #
> # Enable LiteX SoC Builder specific drivers
> #
> # CONFIG_LITEX_SOC_CONTROLLER is not set
> # end of Enable LiteX SoC Builder specific drivers
>=20
> # CONFIG_WPCM450_SOC is not set
>=20
> #
> # ST SoC drivers
> #
> # end of ST SoC drivers
>=20
> #
> # StarFive SoC (System On Chip) specific Drivers
> #
> # end of StarFive SoC (System On Chip) specific Drivers
>=20
> # CONFIG_SOC_TI is not set
>=20
> #
> # Xilinx SoC drivers
> #
> # end of Xilinx SoC drivers
> # end of SOC (System On Chip) specific Drivers
>=20
> #
> # PM Domains
> #
>=20
> #
> # Amlogic PM Domains
> #
> # end of Amlogic PM Domains
>=20
> #
> # Broadcom PM Domains
> #
> # end of Broadcom PM Domains
>=20
> #
> # i.MX PM Domains
> #
> # end of i.MX PM Domains
>=20
> #
> # Qualcomm PM Domains
> #
> # end of Qualcomm PM Domains
> # end of PM Domains
>=20
> # CONFIG_PM_DEVFREQ is not set
> # CONFIG_EXTCON is not set
> # CONFIG_MEMORY is not set
> # CONFIG_IIO is not set
> # CONFIG_NTB is not set
> # CONFIG_PWM is not set
>=20
> #
> # IRQ chip support
> #
> CONFIG_IRQCHIP=3Dy
> # CONFIG_AL_FIC is not set
> # CONFIG_XILINX_INTC is not set
> # end of IRQ chip support
>=20
> # CONFIG_IPACK_BUS is not set
> # CONFIG_RESET_CONTROLLER is not set
>=20
> #
> # PHY Subsystem
> #
> # CONFIG_GENERIC_PHY is not set
> # CONFIG_PHY_CAN_TRANSCEIVER is not set
> # CONFIG_PHY_NXP_PTN3222 is not set
>=20
> #
> # PHY drivers for Broadcom platforms
> #
> # CONFIG_BCM_KONA_USB2_PHY is not set
> # end of PHY drivers for Broadcom platforms
>=20
> # CONFIG_PHY_CADENCE_DPHY is not set
> # CONFIG_PHY_CADENCE_DPHY_RX is not set
> # CONFIG_PHY_CADENCE_SALVO is not set
> # CONFIG_PHY_PXA_28NM_HSIC is not set
> # CONFIG_PHY_PXA_28NM_USB2 is not set
> # CONFIG_PHY_TI_DS125DF111 is not set
> # end of PHY Subsystem
>=20
> # CONFIG_POWERCAP is not set
> # CONFIG_MCB is not set
>=20
> #
> # Performance monitor support
> #
> # CONFIG_DWC_PCIE_PMU is not set
> # end of Performance monitor support
>=20
> # CONFIG_RAS is not set
> # CONFIG_USB4 is not set
>=20
> #
> # Android
> #
> # end of Android
>=20
> # CONFIG_DAX is not set
> CONFIG_NVMEM=3Dy
> CONFIG_NVMEM_SYSFS=3Dy
> CONFIG_NVMEM_LAYOUTS=3Dy
>=20
> #
> # Layout Types
> #
> # CONFIG_NVMEM_LAYOUT_SL28_VPD is not set
> # CONFIG_NVMEM_LAYOUT_ONIE_TLV is not set
> # CONFIG_NVMEM_LAYOUT_U_BOOT_ENV is not set
> # end of Layout Types
>=20
> # CONFIG_EEPROM_AT24 is not set
> # CONFIG_EEPROM_EE1004 is not set
> # CONFIG_EEPROM_M24LR is not set
> # CONFIG_NVMEM_RMEM is not set
>=20
> #
> # HW tracing support
> #
> # CONFIG_STM is not set
> # CONFIG_INTEL_TH is not set
> # end of HW tracing support
>=20
> # CONFIG_FPGA is not set
> # CONFIG_FSI is not set
> # CONFIG_MUX_CORE is not set
> # CONFIG_SIOX is not set
> # CONFIG_SLIMBUS is not set
> # CONFIG_INTERCONNECT is not set
> # CONFIG_COUNTER is not set
> # CONFIG_MOST is not set
> # CONFIG_PECI is not set
> # CONFIG_HTE is not set
> # end of Device Drivers
>=20
> #
> # File systems
> #
> CONFIG_VALIDATE_FS_PARSER=3Dy
> CONFIG_FS_IOMAP=3Dy
> CONFIG_FS_STACK=3Dy
> CONFIG_BUFFER_HEAD=3Dy
> CONFIG_LEGACY_DIRECT_IO=3Dy
> # CONFIG_EXT2_FS is not set
> CONFIG_EXT4_FS=3Dy
> CONFIG_EXT4_USE_FOR_EXT2=3Dy
> CONFIG_EXT4_FS_POSIX_ACL=3Dy
> # CONFIG_EXT4_FS_SECURITY is not set
> # CONFIG_EXT4_DEBUG is not set
> CONFIG_EXT4_KUNIT_TESTS=3Dm
> CONFIG_JBD2=3Dy
> # CONFIG_JBD2_DEBUG is not set
> CONFIG_FS_MBCACHE=3Dy
> # CONFIG_JFS_FS is not set
> CONFIG_XFS_FS=3Dm
> # CONFIG_XFS_SUPPORT_V4 is not set
> # CONFIG_XFS_SUPPORT_ASCII_CI is not set
> # CONFIG_XFS_QUOTA is not set
> CONFIG_XFS_POSIX_ACL=3Dy
> # CONFIG_XFS_RT is not set
> CONFIG_XFS_DRAIN_INTENTS=3Dy
> CONFIG_XFS_LIVE_HOOKS=3Dy
> CONFIG_XFS_MEMORY_BUFS=3Dy
> CONFIG_XFS_BTREE_IN_MEM=3Dy
> CONFIG_XFS_ONLINE_SCRUB=3Dy
> CONFIG_XFS_ONLINE_SCRUB_STATS=3Dy
> CONFIG_XFS_ONLINE_REPAIR=3Dy
> CONFIG_XFS_WARN=3Dy
> # CONFIG_XFS_DEBUG is not set
> # CONFIG_GFS2_FS is not set
> # CONFIG_OCFS2_FS is not set
> CONFIG_BTRFS_FS=3Dy
> CONFIG_BTRFS_FS_POSIX_ACL=3Dy
> # CONFIG_BTRFS_FS_RUN_SANITY_TESTS is not set
> # CONFIG_BTRFS_DEBUG is not set
> # CONFIG_BTRFS_ASSERT is not set
> # CONFIG_BTRFS_EXPERIMENTAL is not set
> # CONFIG_NILFS2_FS is not set
> # CONFIG_F2FS_FS is not set
> CONFIG_FS_POSIX_ACL=3Dy
> CONFIG_EXPORTFS=3Dy
> # CONFIG_EXPORTFS_BLOCK_OPS is not set
> CONFIG_FILE_LOCKING=3Dy
> # CONFIG_FS_ENCRYPTION is not set
> # CONFIG_FS_VERITY is not set
> CONFIG_FSNOTIFY=3Dy
> CONFIG_DNOTIFY=3Dy
> CONFIG_INOTIFY_USER=3Dy
> CONFIG_FANOTIFY=3Dy
> # CONFIG_FANOTIFY_ACCESS_PERMISSIONS is not set
> # CONFIG_QUOTA is not set
> CONFIG_AUTOFS_FS=3Dy
> CONFIG_FUSE_FS=3Dm
> # CONFIG_CUSE is not set
> CONFIG_VIRTIO_FS=3Dm
> CONFIG_FUSE_PASSTHROUGH=3Dy
> CONFIG_FUSE_IO_URING=3Dy
> # CONFIG_OVERLAY_FS is not set
>=20
> #
> # Caches
> #
> CONFIG_NETFS_SUPPORT=3Dy
> # CONFIG_NETFS_STATS is not set
> # CONFIG_NETFS_DEBUG is not set
> # CONFIG_FSCACHE is not set
> # end of Caches
>=20
> #
> # CD-ROM/DVD Filesystems
> #
> CONFIG_ISO9660_FS=3Dy
> CONFIG_JOLIET=3Dy
> CONFIG_ZISOFS=3Dy
> CONFIG_UDF_FS=3Dm
> # end of CD-ROM/DVD Filesystems
>=20
> #
> # DOS/FAT/EXFAT/NT Filesystems
> #
> CONFIG_FAT_FS=3Dm
> CONFIG_MSDOS_FS=3Dm
> CONFIG_VFAT_FS=3Dm
> CONFIG_FAT_DEFAULT_CODEPAGE=3D437
> CONFIG_FAT_DEFAULT_IOCHARSET=3D"iso8859-1"
> CONFIG_FAT_DEFAULT_UTF8=3Dy
> CONFIG_FAT_KUNIT_TEST=3Dm
> CONFIG_EXFAT_FS=3Dm
> CONFIG_EXFAT_DEFAULT_IOCHARSET=3D"utf8"
> # CONFIG_NTFS_FS is not set
> CONFIG_NTFS3_FS=3Dm
> CONFIG_NTFS3_LZX_XPRESS=3Dy
> # CONFIG_NTFS3_FS_POSIX_ACL is not set
> # end of DOS/FAT/EXFAT/NT Filesystems
>=20
> #
> # Pseudo filesystems
> #
> CONFIG_PROC_FS=3Dy
> # CONFIG_PROC_KCORE is not set
> CONFIG_SYSCTL=3Dy
> CONFIG_PROC_PAGE_MONITOR=3Dy
> # CONFIG_PROC_CHILDREN is not set
> CONFIG_KERNFS=3Dy
> CONFIG_SYSFS=3Dy
> CONFIG_TMPFS=3Dy
> CONFIG_TMPFS_POSIX_ACL=3Dy
> CONFIG_TMPFS_XATTR=3Dy
> # CONFIG_TMPFS_QUOTA is not set
> CONFIG_CONFIGFS_FS=3Dm
> # end of Pseudo filesystems
>=20
> CONFIG_MISC_FILESYSTEMS=3Dy
> # CONFIG_ORANGEFS_FS is not set
> # CONFIG_ADFS_FS is not set
> CONFIG_AFFS_FS=3Dm
> # CONFIG_ECRYPT_FS is not set
> CONFIG_HFS_FS=3Dm
> CONFIG_HFS_KUNIT_TEST=3Dm
> CONFIG_HFSPLUS_FS=3Dm
> CONFIG_HFSPLUS_KUNIT_TEST=3Dm
> CONFIG_BEFS_FS=3Dm
> CONFIG_BEFS_DEBUG=3Dy
> # CONFIG_CRAMFS is not set
> # CONFIG_SQUASHFS is not set
> # CONFIG_MINIX_FS is not set
> # CONFIG_OMFS_FS is not set
> # CONFIG_HPFS_FS is not set
> # CONFIG_QNX4FS_FS is not set
> # CONFIG_QNX6FS_FS is not set
> # CONFIG_ROMFS_FS is not set
> # CONFIG_PSTORE is not set
> # CONFIG_UFS_FS is not set
> # CONFIG_EROFS_FS is not set
> CONFIG_NETWORK_FILESYSTEMS=3Dy
> # CONFIG_NFS_FS is not set
> # CONFIG_NFSD is not set
> # CONFIG_CEPH_FS is not set
> CONFIG_CIFS=3Dm
> # CONFIG_CIFS_STATS2 is not set
> # CONFIG_CIFS_ALLOW_INSECURE_LEGACY is not set
> CONFIG_CIFS_UPCALL=3Dy
> CONFIG_CIFS_XATTR=3Dy
> CONFIG_CIFS_DEBUG=3Dy
> # CONFIG_CIFS_DEBUG2 is not set
> # CONFIG_CIFS_DEBUG_DUMP_KEYS is not set
> CONFIG_CIFS_DFS_UPCALL=3Dy
> CONFIG_CIFS_SWN_UPCALL=3Dy
> # CONFIG_CIFS_COMPRESSION is not set
> # CONFIG_SMB_SERVER is not set
> CONFIG_SMBFS=3Dm
> CONFIG_SMB_KUNIT_TESTS=3Dm
> # CONFIG_CODA_FS is not set
> # CONFIG_AFS_FS is not set
> CONFIG_9P_FS=3Dm
> CONFIG_9P_FS_POSIX_ACL=3Dy
> # CONFIG_9P_FS_SECURITY is not set
> CONFIG_NLS=3Dy
> CONFIG_NLS_DEFAULT=3D"utf8"
> CONFIG_NLS_CODEPAGE_437=3Dm
> # CONFIG_NLS_CODEPAGE_737 is not set
> # CONFIG_NLS_CODEPAGE_775 is not set
> CONFIG_NLS_CODEPAGE_850=3Dm
> # CONFIG_NLS_CODEPAGE_852 is not set
> # CONFIG_NLS_CODEPAGE_855 is not set
> # CONFIG_NLS_CODEPAGE_857 is not set
> # CONFIG_NLS_CODEPAGE_860 is not set
> # CONFIG_NLS_CODEPAGE_861 is not set
> # CONFIG_NLS_CODEPAGE_862 is not set
> # CONFIG_NLS_CODEPAGE_863 is not set
> # CONFIG_NLS_CODEPAGE_864 is not set
> # CONFIG_NLS_CODEPAGE_865 is not set
> # CONFIG_NLS_CODEPAGE_866 is not set
> # CONFIG_NLS_CODEPAGE_869 is not set
> # CONFIG_NLS_CODEPAGE_936 is not set
> # CONFIG_NLS_CODEPAGE_950 is not set
> # CONFIG_NLS_CODEPAGE_932 is not set
> # CONFIG_NLS_CODEPAGE_949 is not set
> # CONFIG_NLS_CODEPAGE_874 is not set
> # CONFIG_NLS_ISO8859_8 is not set
> CONFIG_NLS_CODEPAGE_1250=3Dm
> # CONFIG_NLS_CODEPAGE_1251 is not set
> # CONFIG_NLS_ASCII is not set
> CONFIG_NLS_ISO8859_1=3Dm
> # CONFIG_NLS_ISO8859_2 is not set
> # CONFIG_NLS_ISO8859_3 is not set
> # CONFIG_NLS_ISO8859_4 is not set
> # CONFIG_NLS_ISO8859_5 is not set
> # CONFIG_NLS_ISO8859_6 is not set
> # CONFIG_NLS_ISO8859_7 is not set
> # CONFIG_NLS_ISO8859_9 is not set
> # CONFIG_NLS_ISO8859_13 is not set
> # CONFIG_NLS_ISO8859_14 is not set
> CONFIG_NLS_ISO8859_15=3Dm
> # CONFIG_NLS_KOI8_R is not set
> # CONFIG_NLS_KOI8_U is not set
> CONFIG_NLS_MAC_ROMAN=3Dm
> # CONFIG_NLS_MAC_CELTIC is not set
> # CONFIG_NLS_MAC_CENTEURO is not set
> # CONFIG_NLS_MAC_CROATIAN is not set
> # CONFIG_NLS_MAC_CYRILLIC is not set
> # CONFIG_NLS_MAC_GAELIC is not set
> # CONFIG_NLS_MAC_GREEK is not set
> # CONFIG_NLS_MAC_ICELAND is not set
> # CONFIG_NLS_MAC_INUIT is not set
> # CONFIG_NLS_MAC_ROMANIAN is not set
> # CONFIG_NLS_MAC_TURKISH is not set
> CONFIG_NLS_UTF8=3Dy
> CONFIG_NLS_UCS2_UTILS=3Dm
> # CONFIG_DLM is not set
> # CONFIG_UNICODE is not set
> CONFIG_IO_WQ=3Dy
> # end of File systems
>=20
> #
> # Security options
> #
> CONFIG_KEYS=3Dy
> CONFIG_KEYS_REQUEST_CACHE=3Dy
> # CONFIG_PERSISTENT_KEYRINGS is not set
> # CONFIG_BIG_KEYS is not set
> # CONFIG_TRUSTED_KEYS is not set
> # CONFIG_ENCRYPTED_KEYS is not set
> CONFIG_KEY_DH_OPERATIONS=3Dy
> CONFIG_KEY_NOTIFICATIONS=3Dy
> # CONFIG_SECURITY_DMESG_RESTRICT is not set
> CONFIG_PROC_MEM_ALWAYS_FORCE=3Dy
> # CONFIG_PROC_MEM_FORCE_PTRACE is not set
> # CONFIG_PROC_MEM_NO_FORCE is not set
> CONFIG_SECURITY=3Dy
> # CONFIG_SECURITYFS is not set
> # CONFIG_SECURITY_NETWORK is not set
> # CONFIG_SECURITY_PATH is not set
> # CONFIG_STATIC_USERMODEHELPER is not set
> # CONFIG_SECURITY_SMACK is not set
> # CONFIG_SECURITY_TOMOYO is not set
> # CONFIG_SECURITY_APPARMOR is not set
> # CONFIG_SECURITY_LOADPIN is not set
> CONFIG_SECURITY_YAMA=3Dy
> # CONFIG_SECURITY_SAFESETID is not set
> # CONFIG_SECURITY_LOCKDOWN_LSM is not set
> # CONFIG_SECURITY_LANDLOCK is not set
> # CONFIG_INTEGRITY is not set
> CONFIG_DEFAULT_SECURITY_DAC=3Dy
> CONFIG_LSM=3D"landlock,lockdown,yama,loadpin,safesetid,integrity,bpf"
>=20
> #
> # Kernel hardening options
> #
>=20
> #
> # Memory initialization
> #
> CONFIG_CC_HAS_AUTO_VAR_INIT_PATTERN=3Dy
> CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO_BARE=3Dy
> CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO=3Dy
> # CONFIG_INIT_STACK_NONE is not set
> CONFIG_INIT_STACK_ALL_PATTERN=3Dy
> # CONFIG_INIT_STACK_ALL_ZERO is not set
> CONFIG_CC_HAS_SANCOV_STACK_DEPTH_CALLBACK=3Dy
> # CONFIG_INIT_ON_ALLOC_DEFAULT_ON is not set
> # CONFIG_INIT_ON_FREE_DEFAULT_ON is not set
> # end of Memory initialization
>=20
> #
> # Bounds checking
> #
> CONFIG_FORTIFY_SOURCE=3Dy
> CONFIG_HARDENED_USERCOPY=3Dy
> CONFIG_HARDENED_USERCOPY_DEFAULT_ON=3Dy
> # end of Bounds checking
>=20
> #
> # Hardening of kernel data structures
> #
> CONFIG_LIST_HARDENED=3Dy
> CONFIG_BUG_ON_DATA_CORRUPTION=3Dy
> # end of Hardening of kernel data structures
>=20
> CONFIG_CC_HAS_RANDSTRUCT=3Dy
> CONFIG_RANDSTRUCT_NONE=3Dy
> # CONFIG_RANDSTRUCT_FULL is not set
> # end of Kernel hardening options
> # end of Security options
>=20
> CONFIG_ASYNC_CORE=3Dm
> CONFIG_ASYNC_MEMCPY=3Dm
> CONFIG_ASYNC_XOR=3Dm
> CONFIG_ASYNC_PQ=3Dm
> CONFIG_ASYNC_RAID6_RECOV=3Dm
> CONFIG_CRYPTO=3Dy
>=20
> #
> # Crypto core or helper
> #
> CONFIG_CRYPTO_ALGAPI=3Dy
> CONFIG_CRYPTO_ALGAPI2=3Dy
> CONFIG_CRYPTO_AEAD=3Dm
> CONFIG_CRYPTO_AEAD2=3Dy
> CONFIG_CRYPTO_SIG=3Dy
> CONFIG_CRYPTO_SIG2=3Dy
> CONFIG_CRYPTO_SKCIPHER=3Dm
> CONFIG_CRYPTO_SKCIPHER2=3Dy
> CONFIG_CRYPTO_HASH=3Dy
> CONFIG_CRYPTO_HASH2=3Dy
> CONFIG_CRYPTO_RNG=3Dm
> CONFIG_CRYPTO_RNG2=3Dy
> CONFIG_CRYPTO_AKCIPHER2=3Dy
> CONFIG_CRYPTO_AKCIPHER=3Dy
> CONFIG_CRYPTO_KPP2=3Dy
> CONFIG_CRYPTO_KPP=3Dy
> CONFIG_CRYPTO_ACOMP2=3Dy
> CONFIG_CRYPTO_MANAGER=3Dy
> CONFIG_CRYPTO_MANAGER2=3Dy
> CONFIG_CRYPTO_USER=3Dm
> CONFIG_CRYPTO_SELFTESTS=3Dy
> # CONFIG_CRYPTO_SELFTESTS_FULL is not set
> CONFIG_CRYPTO_NULL=3Dm
> CONFIG_CRYPTO_PCRYPT=3Dm
> CONFIG_CRYPTO_CRYPTD=3Dm
> CONFIG_CRYPTO_AUTHENC=3Dm
> CONFIG_CRYPTO_KRB5ENC=3Dm
> CONFIG_CRYPTO_BENCHMARK=3Dm
> # end of Crypto core or helper
>=20
> #
> # Public-key cryptography
> #
> CONFIG_CRYPTO_RSA=3Dy
> CONFIG_CRYPTO_DH=3Dy
> # CONFIG_CRYPTO_DH_RFC7919_GROUPS is not set
> CONFIG_CRYPTO_ECC=3Dm
> CONFIG_CRYPTO_ECDH=3Dm
> # CONFIG_CRYPTO_ECDSA is not set
> # CONFIG_CRYPTO_ECRDSA is not set
> # CONFIG_CRYPTO_MLDSA is not set
> # end of Public-key cryptography
>=20
> #
> # Block ciphers
> #
> CONFIG_CRYPTO_AES=3Dm
> # CONFIG_CRYPTO_ARIA is not set
> # CONFIG_CRYPTO_BLOWFISH is not set
> CONFIG_CRYPTO_CAMELLIA=3Dm
> # CONFIG_CRYPTO_CAST5 is not set
> # CONFIG_CRYPTO_CAST6 is not set
> # CONFIG_CRYPTO_DES is not set
> # CONFIG_CRYPTO_SERPENT is not set
> # CONFIG_CRYPTO_SM4_GENERIC is not set
> # CONFIG_CRYPTO_TWOFISH is not set
> # end of Block ciphers
>=20
> #
> # Length-preserving ciphers and modes
> #
> CONFIG_CRYPTO_ADIANTUM=3Dm
> CONFIG_CRYPTO_CHACHA20=3Dm
> CONFIG_CRYPTO_CBC=3Dm
> CONFIG_CRYPTO_CTR=3Dm
> CONFIG_CRYPTO_CTS=3Dm
> CONFIG_CRYPTO_ECB=3Dm
> # CONFIG_CRYPTO_HCTR2 is not set
> # CONFIG_CRYPTO_LRW is not set
> CONFIG_CRYPTO_XTS=3Dm
> # end of Length-preserving ciphers and modes
>=20
> #
> # AEAD (authenticated encryption with associated data) ciphers
> #
> # CONFIG_CRYPTO_AEGIS128 is not set
> # CONFIG_CRYPTO_CHACHA20POLY1305 is not set
> CONFIG_CRYPTO_CCM=3Dm
> CONFIG_CRYPTO_GCM=3Dm
> CONFIG_CRYPTO_GENIV=3Dm
> CONFIG_CRYPTO_SEQIV=3Dm
> CONFIG_CRYPTO_ECHAINIV=3Dm
> CONFIG_CRYPTO_ESSIV=3Dm
> # end of AEAD (authenticated encryption with associated data) ciphers
>=20
> #
> # Hashes, digests, and MACs
> #
> CONFIG_CRYPTO_BLAKE2B=3Dy
> CONFIG_CRYPTO_CMAC=3Dm
> CONFIG_CRYPTO_HMAC=3Dy
> # CONFIG_CRYPTO_MD4 is not set
> CONFIG_CRYPTO_MD5=3Dm
> # CONFIG_CRYPTO_RMD160 is not set
> CONFIG_CRYPTO_SHA1=3Dm
> CONFIG_CRYPTO_SHA256=3Dy
> CONFIG_CRYPTO_SHA512=3Dm
> CONFIG_CRYPTO_SHA3=3Dm
> # CONFIG_CRYPTO_SM3 is not set
> # CONFIG_CRYPTO_STREEBOG is not set
> # CONFIG_CRYPTO_WP512 is not set
> # CONFIG_CRYPTO_XCBC is not set
> CONFIG_CRYPTO_XXHASH=3Dy
> # end of Hashes, digests, and MACs
>=20
> #
> # CRCs (cyclic redundancy checks)
> #
> CONFIG_CRYPTO_CRC32C=3Dy
> # CONFIG_CRYPTO_CRC32 is not set
> # end of CRCs (cyclic redundancy checks)
>=20
> #
> # Compression
> #
> CONFIG_CRYPTO_DEFLATE=3Dm
> # CONFIG_CRYPTO_LZO is not set
> # CONFIG_CRYPTO_842 is not set
> # CONFIG_CRYPTO_LZ4 is not set
> # CONFIG_CRYPTO_LZ4HC is not set
> CONFIG_CRYPTO_ZSTD=3Dy
> # end of Compression
>=20
> #
> # Random number generation
> #
> CONFIG_CRYPTO_DRBG=3Dm
> CONFIG_CRYPTO_JITTERENTROPY=3Dm
> CONFIG_CRYPTO_JITTERENTROPY_MEMORY_BLOCKS=3D64
> CONFIG_CRYPTO_JITTERENTROPY_MEMORY_BLOCKSIZE=3D32
> CONFIG_CRYPTO_JITTERENTROPY_OSR=3D1
> CONFIG_CRYPTO_KDF800108_CTR=3Dy
> # end of Random number generation
>=20
> #
> # Userspace interface (deprecated)
> #
> CONFIG_CRYPTO_USER_API=3Dy
> CONFIG_CRYPTO_USER_API_HASH=3Dy
> CONFIG_CRYPTO_USER_API_SKCIPHER=3Dm
> CONFIG_CRYPTO_USER_API_RNG=3Dm
> # CONFIG_CRYPTO_USER_API_RNG_CAVP is not set
> CONFIG_CRYPTO_USER_API_AEAD=3Dm
> # CONFIG_CRYPTO_USER_API_ENABLE_OBSOLETE is not set
> # end of Userspace interface (deprecated)
>=20
> #
> # Accelerated Cryptographic Algorithms for CPU (powerpc)
> #
> # end of Accelerated Cryptographic Algorithms for CPU (powerpc)
>=20
> # CONFIG_CRYPTO_HW is not set
> CONFIG_ASYMMETRIC_KEY_TYPE=3Dy
> CONFIG_ASYMMETRIC_PUBLIC_KEY_SUBTYPE=3Dy
> CONFIG_X509_CERTIFICATE_PARSER=3Dy
> CONFIG_PKCS8_PRIVATE_KEY_PARSER=3Dm
> CONFIG_PKCS7_MESSAGE_PARSER=3Dy
> # CONFIG_PKCS7_TEST_KEY is not set
> # CONFIG_SIGNED_PE_FILE_VERIFICATION is not set
> # CONFIG_FIPS_SIGNATURE_SELFTEST is not set
>=20
> #
> # Certificates for signature checking
> #
> CONFIG_SYSTEM_TRUSTED_KEYRING=3Dy
> CONFIG_SYSTEM_TRUSTED_KEYS=3D""
> # CONFIG_SYSTEM_EXTRA_CERTIFICATE is not set
> # CONFIG_SECONDARY_TRUSTED_KEYRING is not set
> # CONFIG_SYSTEM_BLACKLIST_KEYRING is not set
> CONFIG_OPENSSL_SUPPORTS_ML_DSA=3Dy
> # end of Certificates for signature checking
>=20
> CONFIG_CRYPTO_KRB5=3Dm
> CONFIG_CRYPTO_KRB5_SELFTESTS=3Dy
> CONFIG_BINARY_PRINTF=3Dy
>=20
> #
> # Library routines
> #
> CONFIG_LINEAR_RANGES=3Dm
> # CONFIG_PACKING is not set
> CONFIG_BITREVERSE=3Dy
> CONFIG_GENERIC_BITREVERSE=3Dy
> CONFIG_GENERIC_STRNCPY_FROM_USER=3Dy
> CONFIG_GENERIC_STRNLEN_USER=3Dy
> CONFIG_GENERIC_NET_UTILS=3Dy
> # CONFIG_CORDIC is not set
> CONFIG_POLYNOMIAL=3Dm
> CONFIG_PRIME_NUMBERS=3Dm
> CONFIG_CRC16=3Dy
> CONFIG_CRC_CCITT=3Dm
> CONFIG_CRC_ITU_T=3Dm
> CONFIG_CRC32=3Dy
> CONFIG_CRC_OPTIMIZATIONS=3Dy
> CONFIG_CRC_KUNIT_TEST=3Dm
> # CONFIG_CRC_ENABLE_ALL_FOR_KUNIT is not set
> CONFIG_CRC_BENCHMARK=3Dy
> CONFIG_CRYPTO_HASH_INFO=3Dy
> CONFIG_CRYPTO_LIB_UTILS=3Dy
> CONFIG_CRYPTO_LIB_AES=3Dy
> CONFIG_CRYPTO_LIB_AES_CBC=3Dy
> CONFIG_CRYPTO_LIB_AES_CBC_MACS=3Dm
> CONFIG_CRYPTO_LIB_AES_CCM=3Dm
> CONFIG_CRYPTO_LIB_AES_CTR=3Dm
> CONFIG_CRYPTO_LIB_AES_ECB=3Dy
> CONFIG_CRYPTO_LIB_AES_GCM=3Dm
> CONFIG_CRYPTO_LIB_AES_XTS=3Dm
> CONFIG_CRYPTO_LIB_ARC4=3Dm
> CONFIG_CRYPTO_LIB_BLAKE2B=3Dy
> CONFIG_CRYPTO_LIB_CHACHA=3Dm
> CONFIG_CRYPTO_LIB_CURVE25519=3Dm
> CONFIG_CRYPTO_LIB_CURVE25519_GENERIC=3Dy
> CONFIG_CRYPTO_LIB_GF128HASH=3Dy
> CONFIG_CRYPTO_LIB_MD5=3Dm
> CONFIG_CRYPTO_LIB_NH=3Dm
> CONFIG_CRYPTO_LIB_POLY1305=3Dm
> CONFIG_CRYPTO_LIB_POLY1305_GENERIC=3Dy
> CONFIG_CRYPTO_LIB_POLY1305_RSIZE=3D1
> CONFIG_CRYPTO_LIB_CHACHA20POLY1305=3Dm
> CONFIG_CRYPTO_LIB_SHA1=3Dy
> CONFIG_CRYPTO_LIB_SHA1_ARCH=3Dy
> CONFIG_CRYPTO_LIB_SHA256=3Dy
> CONFIG_CRYPTO_LIB_SHA512=3Dm
> CONFIG_CRYPTO_LIB_SHA3=3Dm
> CONFIG_XOR_BLOCKS=3Dy
> CONFIG_XOR_BLOCKS_ARCH=3Dy
> CONFIG_XOR_KUNIT_TEST=3Dm
> CONFIG_XOR_BENCHMARK=3Dy
> CONFIG_RAID6_PQ=3Dy
> CONFIG_RAID6_PQ_ARCH=3Dy
> CONFIG_RAID6_PQ_KUNIT_TEST=3Dm
> CONFIG_RAID6_PQ_KUNIT_BENCHMARK=3Dy
> CONFIG_RAID6_PQ_BENCHMARK=3Dy
> CONFIG_XXHASH=3Dy
> CONFIG_AUDIT_ARCH_COMPAT_GENERIC=3Dy
> CONFIG_ZLIB_INFLATE=3Dy
> CONFIG_ZLIB_DEFLATE=3Dy
> CONFIG_LZO_COMPRESS=3Dy
> CONFIG_LZO_DECOMPRESS=3Dy
> CONFIG_ZSTD_COMMON=3Dy
> CONFIG_ZSTD_COMPRESS=3Dy
> CONFIG_ZSTD_DECOMPRESS=3Dy
> # CONFIG_XZ_DEC is not set
> CONFIG_DECOMPRESS_GZIP=3Dy
> CONFIG_GENERIC_ALLOCATOR=3Dy
> CONFIG_REED_SOLOMON=3Dm
> CONFIG_REED_SOLOMON_ENC16=3Dy
> CONFIG_REED_SOLOMON_DEC16=3Dy
> CONFIG_INTERVAL_TREE=3Dy
> CONFIG_ASSOCIATIVE_ARRAY=3Dy
> CONFIG_HAS_IOMEM=3Dy
> CONFIG_HAS_IOPORT=3Dy
> CONFIG_HAS_IOPORT_MAP=3Dy
> CONFIG_HAS_DMA=3Dy
> CONFIG_NEED_SG_DMA_LENGTH=3Dy
> CONFIG_DMA_DECLARE_COHERENT=3Dy
> CONFIG_ARCH_DMA_DEFAULT_COHERENT=3Dy
> # CONFIG_DMA_API_DEBUG is not set
> # CONFIG_DMA_MAP_BENCHMARK is not set
> CONFIG_SGL_ALLOC=3Dy
> CONFIG_CPU_RMAP=3Dy
> CONFIG_DQL=3Dy
> CONFIG_GLOB=3Dy
> CONFIG_NLATTR=3Dy
> CONFIG_GENERIC_ATOMIC64=3Dy
> CONFIG_CLZ_TAB=3Dy
> # CONFIG_IRQ_POLL is not set
> CONFIG_MPILIB=3Dy
> CONFIG_DIMLIB=3Dy
> CONFIG_LIBFDT=3Dy
> CONFIG_OID_REGISTRY=3Dy
> CONFIG_VDSO_DATASTORE=3Dy
> CONFIG_GENERIC_GETTIMEOFDAY=3Dy
> CONFIG_VDSO_GETRANDOM=3Dy
> CONFIG_FONT_SUPPORT=3Dy
> CONFIG_FONTS=3Dy
> CONFIG_FONT_8x8=3Dy
> CONFIG_FONT_8x16=3Dy
> # CONFIG_FONT_6x11 is not set
> # CONFIG_FONT_7x14 is not set
> # CONFIG_FONT_PEARL_8x8 is not set
> # CONFIG_FONT_ACORN_8x8 is not set
> # CONFIG_FONT_MINI_4x6 is not set
> # CONFIG_FONT_6x10 is not set
> # CONFIG_FONT_10x18 is not set
> # CONFIG_FONT_SUN8x16 is not set
> # CONFIG_FONT_SUN12x22 is not set
> # CONFIG_FONT_TER10x18 is not set
> CONFIG_FONT_TER16x32=3Dy
> # CONFIG_FONT_6x8 is not set
> CONFIG_SG_POOL=3Dy
> CONFIG_ARCH_HAS_PMEM_API=3Dy
> CONFIG_ARCH_HAS_UACCESS_FLUSHCACHE=3Dy
> CONFIG_ARCH_STACKWALK=3Dy
> CONFIG_STACKDEPOT=3Dy
> CONFIG_STACKDEPOT_MAX_FRAMES=3D64
> CONFIG_SBITMAP=3Dy
> # CONFIG_LWQ_TEST is not set
> # end of Library routines
>=20
> CONFIG_GENERIC_IOREMAP=3Dy
> CONFIG_UNION_FIND=3Dy
>=20
> #
> # Kernel hacking
> #
>=20
> #
> # printk and dmesg options
> #
> CONFIG_PRINTK_TIME=3Dy
> # CONFIG_PRINTK_CALLER is not set
> # CONFIG_STACKTRACE_BUILD_ID is not set
> CONFIG_CONSOLE_LOGLEVEL_DEFAULT=3D7
> CONFIG_CONSOLE_LOGLEVEL_QUIET=3D4
> CONFIG_MESSAGE_LOGLEVEL_DEFAULT=3D4
> # CONFIG_DYNAMIC_DEBUG is not set
> # CONFIG_DYNAMIC_DEBUG_CORE is not set
> CONFIG_SYMBOLIC_ERRNAME=3Dy
> CONFIG_DEBUG_BUGVERBOSE=3Dy
> # CONFIG_DEBUG_BUGVERBOSE_DETAILED is not set
> # end of printk and dmesg options
>=20
> CONFIG_DEBUG_KERNEL=3Dy
> # CONFIG_DEBUG_MISC is not set
>=20
> #
> # Compile-time checks and compiler options
> #
> CONFIG_AS_HAS_NON_CONST_ULEB128=3Dy
> CONFIG_DEBUG_INFO_NONE=3Dy
> # CONFIG_DEBUG_INFO_DWARF_TOOLCHAIN_DEFAULT is not set
> # CONFIG_DEBUG_INFO_DWARF4 is not set
> # CONFIG_DEBUG_INFO_DWARF5 is not set
> CONFIG_FRAME_WARN=3D1024
> CONFIG_STRIP_ASM_SYMS=3Dy
> # CONFIG_HEADERS_INSTALL is not set
> CONFIG_SECTION_MISMATCH_WARN_ONLY=3Dy
> # CONFIG_DEBUG_FORCE_FUNCTION_ALIGN_64B is not set
> CONFIG_OBJTOOL=3Dy
> CONFIG_OBJTOOL_WERROR=3Dy
> # CONFIG_VMLINUX_MAP is not set
> CONFIG_WARN_CONTEXT_ANALYSIS=3Dy
> # CONFIG_WARN_CONTEXT_ANALYSIS_ALL is not set
> # end of Compile-time checks and compiler options
>=20
> #
> # Generic Kernel Debugging Instruments
> #
> # CONFIG_MAGIC_SYSRQ is not set
> CONFIG_DEBUG_FS=3Dy
> CONFIG_DEBUG_FS_ALLOW_ALL=3Dy
> # CONFIG_DEBUG_FS_ALLOW_NONE is not set
> CONFIG_HAVE_ARCH_KGDB=3Dy
> # CONFIG_KGDB is not set
> CONFIG_ARCH_HAS_UBSAN=3Dy
> # CONFIG_UBSAN is not set
> CONFIG_HAVE_ARCH_KCSAN=3Dy
> CONFIG_HAVE_KCSAN_COMPILER=3Dy
> # CONFIG_KCSAN is not set
> # end of Generic Kernel Debugging Instruments
>=20
> #
> # Networking Debugging
> #
> # CONFIG_NET_DEV_REFCNT_TRACKER is not set
> # CONFIG_NET_NS_REFCNT_TRACKER is not set
> # CONFIG_DEBUG_NET is not set
> # CONFIG_DEBUG_NET_SMALL_RTNL is not set
> # end of Networking Debugging
>=20
> #
> # Memory Debugging
> #
> CONFIG_PAGE_EXTENSION=3Dy
> CONFIG_DEBUG_PAGEALLOC=3Dy
> # CONFIG_DEBUG_PAGEALLOC_ENABLE_DEFAULT is not set
> CONFIG_SLUB_DEBUG=3Dy
> # CONFIG_SLUB_DEBUG_ON is not set
> CONFIG_PAGE_OWNER=3Dy
> CONFIG_PAGE_TABLE_CHECK=3Dy
> CONFIG_PAGE_TABLE_CHECK_ENFORCED=3Dy
> CONFIG_PAGE_POISONING=3Dy
> # CONFIG_DEBUG_PAGE_REF is not set
> CONFIG_DEBUG_RODATA_TEST=3Dy
> # CONFIG_PTDUMP_DEBUGFS is not set
> CONFIG_HAVE_DEBUG_KMEMLEAK=3Dy
> # CONFIG_DEBUG_KMEMLEAK is not set
> # CONFIG_PER_VMA_LOCK_STATS is not set
> CONFIG_MEM_ALLOC_PROFILING=3Dy
> CONFIG_MEM_ALLOC_PROFILING_ENABLED_BY_DEFAULT=3Dy
> CONFIG_MEM_ALLOC_PROFILING_DEBUG=3Dy
> CONFIG_DEBUG_OBJECTS=3Dy
> # CONFIG_DEBUG_OBJECTS_SELFTEST is not set
> # CONFIG_DEBUG_OBJECTS_FREE is not set
> CONFIG_DEBUG_OBJECTS_TIMERS=3Dy
> # CONFIG_DEBUG_OBJECTS_WORK is not set
> # CONFIG_DEBUG_OBJECTS_RCU_HEAD is not set
> # CONFIG_DEBUG_OBJECTS_PERCPU_COUNTER is not set
> CONFIG_DEBUG_OBJECTS_ENABLE_DEFAULT=3D1
> # CONFIG_SHRINKER_DEBUG is not set
> # CONFIG_DEBUG_STACK_USAGE is not set
> CONFIG_SCHED_STACK_END_CHECK=3Dy
> CONFIG_ARCH_HAS_DEBUG_VM_PGTABLE=3Dy
> # CONFIG_DEBUG_VFS is not set
> # CONFIG_DEBUG_VM is not set
> CONFIG_DEBUG_VM_PGTABLE=3Dy
> CONFIG_ARCH_HAS_DEBUG_VIRTUAL=3Dy
> # CONFIG_DEBUG_VIRTUAL is not set
> CONFIG_DEBUG_MEMORY_INIT=3Dy
> # CONFIG_DEBUG_PER_CPU_MAPS is not set
> # CONFIG_DEBUG_KMAP_LOCAL is not set
> # CONFIG_DEBUG_HIGHMEM is not set
> CONFIG_HAVE_DEBUG_STACKOVERFLOW=3Dy
> # CONFIG_DEBUG_STACKOVERFLOW is not set
> CONFIG_CODE_TAGGING=3Dy
> CONFIG_HAVE_ARCH_KASAN=3Dy
> CONFIG_HAVE_ARCH_KASAN_VMALLOC=3Dy
> CONFIG_CC_HAS_KASAN_GENERIC=3Dy
> CONFIG_CC_HAS_WORKING_NOSANITIZE_ADDRESS=3Dy
> # CONFIG_KASAN is not set
> CONFIG_HAVE_ARCH_KFENCE=3Dy
> CONFIG_KFENCE=3Dy
> CONFIG_KFENCE_SAMPLE_INTERVAL=3D100
> CONFIG_KFENCE_NUM_OBJECTS=3D255
> CONFIG_KFENCE_DEFERRABLE=3Dy
> # CONFIG_KFENCE_STATIC_KEYS is not set
> CONFIG_KFENCE_STRESS_TEST_FAULTS=3D0
> # CONFIG_KFENCE_KUNIT_TEST is not set
> CONFIG_HAVE_KMSAN_COMPILER=3Dy
> # end of Memory Debugging
>=20
> # CONFIG_DEBUG_SHIRQ is not set
>=20
> #
> # Debug Oops, Lockups and Hangs
> #
> # CONFIG_PANIC_ON_OOPS is not set
> CONFIG_LOCKUP_DETECTOR=3Dy
> CONFIG_SOFTLOCKUP_DETECTOR=3Dy
> CONFIG_BOOTPARAM_SOFTLOCKUP_PANIC=3D0
> CONFIG_HAVE_HARDLOCKUP_DETECTOR_BUDDY=3Dy
> CONFIG_HARDLOCKUP_DETECTOR=3Dy
> # CONFIG_HARDLOCKUP_DETECTOR_PERF is not set
> CONFIG_HARDLOCKUP_DETECTOR_BUDDY=3Dy
> # CONFIG_HARDLOCKUP_DETECTOR_ARCH is not set
> CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER=3Dy
> CONFIG_BOOTPARAM_HARDLOCKUP_PANIC=3Dy
> CONFIG_DETECT_HUNG_TASK=3Dy
> CONFIG_DEFAULT_HUNG_TASK_TIMEOUT=3D10
> CONFIG_BOOTPARAM_HUNG_TASK_PANIC=3D0
> CONFIG_DETECT_HUNG_TASK_BLOCKER=3Dy
> CONFIG_WQ_WATCHDOG=3Dy
> CONFIG_BOOTPARAM_WQ_STALL_PANIC=3D0
> # CONFIG_WQ_CPU_INTENSIVE_REPORT is not set
> # CONFIG_TEST_LOCKUP is not set
> # end of Debug Oops, Lockups and Hangs
>=20
> #
> # Scheduler Debugging
> #
> CONFIG_SCHED_INFO=3Dy
> # CONFIG_SCHEDSTATS is not set
> # end of Scheduler Debugging
>=20
> # CONFIG_DEBUG_PREEMPT is not set
> # CONFIG_DEBUG_ATOMIC is not set
>=20
> #
> # Lock Debugging (spinlocks, mutexes, etc...)
> #
> CONFIG_LOCK_DEBUGGING_SUPPORT=3Dy
> # CONFIG_PROVE_LOCKING is not set
> # CONFIG_LOCK_STAT is not set
> CONFIG_DEBUG_RT_MUTEXES=3Dy
> CONFIG_DEBUG_SPINLOCK=3Dy
> CONFIG_DEBUG_MUTEXES=3Dy
> # CONFIG_DEBUG_WW_MUTEX_SLOWPATH is not set
> CONFIG_DEBUG_RWSEMS=3Dy
> # CONFIG_DEBUG_LOCK_ALLOC is not set
> # CONFIG_DEBUG_ATOMIC_SLEEP is not set
> # CONFIG_DEBUG_LOCKING_API_SELFTESTS is not set
> # CONFIG_LOCK_TORTURE_TEST is not set
> # CONFIG_WW_MUTEX_SELFTEST is not set
> # CONFIG_SCF_TORTURE_TEST is not set
> # end of Lock Debugging (spinlocks, mutexes, etc...)
>=20
> # CONFIG_DEBUG_IRQFLAGS is not set
> CONFIG_STACKTRACE=3Dy
> # CONFIG_DEBUG_KOBJECT is not set
> CONFIG_DEBUG_KOBJECT_RELEASE=3Dy
>=20
> #
> # Debug kernel data structures
> #
> CONFIG_DEBUG_LIST=3Dy
> # CONFIG_DEBUG_PLIST is not set
> CONFIG_DEBUG_SG=3Dy
> CONFIG_DEBUG_NOTIFIERS=3Dy
> CONFIG_DEBUG_MAPLE_TREE=3Dy
> # end of Debug kernel data structures
>=20
> #
> # RCU Debugging
> #
> # CONFIG_RCU_SCALE_TEST is not set
> # CONFIG_RCU_TORTURE_TEST is not set
> # CONFIG_RCU_REF_SCALE_TEST is not set
> CONFIG_RCU_CPU_STALL_TIMEOUT=3D60
> CONFIG_RCU_EXP_CPU_STALL_TIMEOUT=3D0
> CONFIG_RCU_CPU_STALL_CPUTIME=3Dy
> # CONFIG_RCU_TRACE is not set
> # CONFIG_RCU_EQS_DEBUG is not set
> # end of RCU Debugging
>=20
> # CONFIG_DEBUG_WQ_FORCE_RR_CPU is not set
> # CONFIG_CPU_HOTPLUG_STATE_CONTROL is not set
> # CONFIG_LATENCYTOP is not set
> CONFIG_NOP_TRACER=3Dy
> CONFIG_HAVE_FUNCTION_GRAPH_TRACER=3Dy
> CONFIG_HAVE_FUNCTION_GRAPH_FREGS=3Dy
> CONFIG_HAVE_FTRACE_GRAPH_FUNC=3Dy
> CONFIG_HAVE_DYNAMIC_FTRACE=3Dy
> CONFIG_HAVE_DYNAMIC_FTRACE_WITH_REGS=3Dy
> CONFIG_HAVE_DYNAMIC_FTRACE_WITH_ARGS=3Dy
> CONFIG_HAVE_FTRACE_REGS_HAVING_PT_REGS=3Dy
> CONFIG_HAVE_SYSCALL_TRACEPOINTS=3Dy
> CONFIG_HAVE_OBJTOOL_MCOUNT=3Dy
> CONFIG_HAVE_C_RECORDMCOUNT=3Dy
> CONFIG_TRACE_CLOCK=3Dy
> CONFIG_RING_BUFFER=3Dy
> CONFIG_EVENT_TRACING=3Dy
> # CONFIG_EVENT_TRACING_TEST is not set
> CONFIG_CONTEXT_SWITCH_TRACER=3Dy
> CONFIG_TRACING=3Dy
> CONFIG_GENERIC_TRACER=3Dy
> CONFIG_TRACING_SUPPORT=3Dy
> CONFIG_FTRACE=3Dy
> # CONFIG_TRACEFS_AUTOMOUNT_DEPRECATED is not set
> # CONFIG_BOOTTIME_TRACING is not set
> # CONFIG_IRQSOFF_TRACER is not set
> # CONFIG_PREEMPT_TRACER is not set
> # CONFIG_SCHED_TRACER is not set
> # CONFIG_HWLAT_TRACER is not set
> # CONFIG_OSNOISE_TRACER is not set
> # CONFIG_TIMERLAT_TRACER is not set
> CONFIG_FTRACE_SYSCALLS=3Dy
> CONFIG_TRACE_SYSCALL_BUF_SIZE_DEFAULT=3D63
> # CONFIG_TRACER_SNAPSHOT is not set
> CONFIG_BRANCH_PROFILE_NONE=3Dy
> # CONFIG_PROFILE_ANNOTATED_BRANCHES is not set
> CONFIG_BLK_DEV_IO_TRACE=3Dy
> # CONFIG_UPROBE_EVENTS is not set
> # CONFIG_EPROBE_EVENTS is not set
> # CONFIG_SYNTH_EVENTS is not set
> # CONFIG_USER_EVENTS is not set
> # CONFIG_HIST_TRIGGERS is not set
> # CONFIG_TRACE_EVENT_INJECT is not set
> # CONFIG_TRACEPOINT_BENCHMARK is not set
> # CONFIG_RING_BUFFER_BENCHMARK is not set
> # CONFIG_TRACE_EVAL_MAP_FILE is not set
> # CONFIG_FTRACE_STARTUP_TEST is not set
> # CONFIG_RING_BUFFER_STARTUP_TEST is not set
> # CONFIG_RING_BUFFER_VALIDATE_TIME_DELTAS is not set
> # CONFIG_RING_BUFFER_PERSISTENT_INJECT is not set
> # CONFIG_PREEMPTIRQ_DELAY_TEST is not set
> # CONFIG_RV is not set
> # CONFIG_TRACE_REMOTE_TEST is not set
> # CONFIG_SAMPLES is not set
> CONFIG_ARCH_HAS_DEVMEM_IS_ALLOWED=3Dy
> CONFIG_STRICT_DEVMEM=3Dy
> CONFIG_IO_STRICT_DEVMEM=3Dy
>=20
> #
> # powerpc Debugging
> #
> # CONFIG_PPC_DISABLE_WERROR is not set
> CONFIG_PPC_WERROR=3Dy
> CONFIG_PRINT_STACK_DEPTH=3D64
> # CONFIG_PPC_EMULATED_STATS is not set
> # CONFIG_CODE_PATCHING_SELFTEST is not set
> # CONFIG_JUMP_LABEL_FEATURE_CHECKS is not set
> # CONFIG_FTR_FIXUP_SELFTEST is not set
> # CONFIG_MSI_BITMAP_SELFTEST is not set
> # CONFIG_XMON is not set
> # CONFIG_BDI_SWITCH is not set
> # CONFIG_BOOTX_TEXT is not set
> # CONFIG_PPC_EARLY_DEBUG is not set
> # end of powerpc Debugging
>=20
> #
> # Kernel Testing and Coverage
> #
> CONFIG_KUNIT=3Dm
> CONFIG_KUNIT_DEBUGFS=3Dy
> # CONFIG_KUNIT_TEST is not set
> # CONFIG_KUNIT_EXAMPLE_TEST is not set
> # CONFIG_KUNIT_ALL_TESTS is not set
> CONFIG_KUNIT_DEFAULT_ENABLED=3Dy
> CONFIG_KUNIT_AUTORUN_ENABLED=3Dy
> CONFIG_KUNIT_DEFAULT_FILTER_GLOB=3D""
> CONFIG_KUNIT_DEFAULT_FILTER=3D""
> CONFIG_KUNIT_DEFAULT_FILTER_ACTION=3D""
> CONFIG_KUNIT_DEFAULT_TIMEOUT=3D300
> # CONFIG_NOTIFIER_ERROR_INJECTION is not set
> # CONFIG_FAULT_INJECTION is not set
> CONFIG_ARCH_HAS_KCOV=3Dy
> # CONFIG_KCOV is not set
> CONFIG_RUNTIME_TESTING_MENU=3Dy
> # CONFIG_TEST_DHRY is not set
> # CONFIG_LKDTM is not set
> CONFIG_CPUMASK_KUNIT_TEST=3Dm
> CONFIG_TEST_LIST_SORT=3Dm
> CONFIG_TEST_SORT=3Dm
> CONFIG_TEST_DIV64=3Dm
> CONFIG_TEST_MULDIV64=3Dy
> CONFIG_TEST_IOV_ITER=3Dm
> CONFIG_BACKTRACE_SELF_TEST=3Dm
> # CONFIG_TEST_REF_TRACKER is not set
> CONFIG_RBTREE_TEST=3Dm
> CONFIG_REED_SOLOMON_TEST=3Dm
> CONFIG_INTERVAL_TREE_TEST=3Dm
> CONFIG_PERCPU_TEST=3Dm
> CONFIG_ATOMIC64_SELFTEST=3Dy
> CONFIG_ASYNC_RAID6_TEST=3Dm
> # CONFIG_TEST_HEXDUMP is not set
> CONFIG_PRINTF_KUNIT_TEST=3Dm
> CONFIG_SCANF_KUNIT_TEST=3Dm
> CONFIG_SEQ_BUF_KUNIT_TEST=3Dm
> CONFIG_STRING_KUNIT_TEST=3Dm
> CONFIG_STRING_HELPERS_KUNIT_TEST=3Dm
> CONFIG_STRING_KUNIT_BENCH=3Dy
> CONFIG_FFS_KUNIT_TEST=3Dm
> # CONFIG_TEST_KSTRTOX is not set
> CONFIG_TEST_BITMAP=3Dy
> CONFIG_TEST_XARRAY=3Dm
> CONFIG_TEST_MAPLE_TREE=3Dm
> # CONFIG_TEST_RHASHTABLE is not set
> # CONFIG_TEST_IDA is not set
> # CONFIG_TEST_LKM is not set
> CONFIG_TEST_BITOPS=3Dm
> CONFIG_TEST_VMALLOC=3Dm
> CONFIG_TEST_WORKQUEUE=3Dm
> CONFIG_FIND_BIT_BENCHMARK=3Dm
> CONFIG_REGION_ALLOC_BENCHMARK=3Dm
> # CONFIG_TEST_FIRMWARE is not set
> # CONFIG_TEST_SYSCTL is not set
> CONFIG_BITOPS_KUNIT=3Dm
> CONFIG_BITFIELD_KUNIT=3Dm
> CONFIG_CHECKSUM_KUNIT=3Dm
> CONFIG_UTIL_MACROS_KUNIT=3Dm
> CONFIG_HASH_KUNIT_TEST=3Dm
> CONFIG_RESOURCE_KUNIT_TEST=3Dm
> # CONFIG_SYSCTL_KUNIT_TEST is not set
> CONFIG_ERRSEQ_KUNIT_TEST=3Dm
> CONFIG_KFIFO_KUNIT_TEST=3Dm
> CONFIG_LIST_KUNIT_TEST=3Dm
> CONFIG_LIST_PRIVATE_KUNIT_TEST=3Dm
> CONFIG_HASHTABLE_KUNIT_TEST=3Dm
> CONFIG_LINEAR_RANGES_TEST=3Dm
> # CONFIG_CONTEXT_ANALYSIS_TEST is not set
> CONFIG_DIMLIB_KUNIT_TEST=3Dm
> CONFIG_CMDLINE_KUNIT_TEST=3Dm
> CONFIG_BASE64_KUNIT=3Dm
> CONFIG_BITS_TEST=3Dm
> CONFIG_SLUB_KUNIT_TEST=3Dm
> CONFIG_MEMCPY_KUNIT_TEST=3Dm
> CONFIG_MIN_HEAP_KUNIT_TEST=3Dm
> CONFIG_IS_SIGNED_TYPE_KUNIT_TEST=3Dm
> CONFIG_OVERFLOW_KUNIT_TEST=3Dm
> CONFIG_RANDSTRUCT_KUNIT_TEST=3Dm
> CONFIG_STACKINIT_KUNIT_TEST=3Dm
> CONFIG_FORTIFY_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_AES_CBC_MACS_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_AES_CCM_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_AES_GCM_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_BLAKE2B_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_BLAKE2S_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_CHACHA20POLY1305_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_CURVE25519_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_GHASH_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_MD5_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_NH_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_POLY1305_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_POLYVAL_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_SHA1_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_SHA256_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_SHA512_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_SHA3_KUNIT_TEST=3Dm
> CONFIG_CRYPTO_LIB_SIPHASH_KUNIT_TEST=3Dm
> # CONFIG_CRYPTO_LIB_ENABLE_ALL_FOR_KUNIT is not set
> CONFIG_CRYPTO_LIB_BENCHMARK_VISIBLE=3Dy
> CONFIG_CRYPTO_LIB_BENCHMARK=3Dy
> CONFIG_USERCOPY_KUNIT_TEST=3Dm
> # CONFIG_BLACKHOLE_DEV_KUNIT_TEST is not set
> CONFIG_TEST_UDELAY=3Dm
> # CONFIG_TEST_STATIC_KEYS is not set
> # CONFIG_TEST_KMOD is not set
> # CONFIG_TEST_KALLSYMS is not set
> CONFIG_TEST_MEMCAT_P=3Dm
> CONFIG_TEST_MEMINIT=3Dm
> CONFIG_TEST_FREE_PAGES=3Dm
> CONFIG_TEST_OBJPOOL=3Dm
> CONFIG_RATELIMIT_KUNIT_TEST=3Dm
> CONFIG_UUID_KUNIT_TEST=3Dm
> CONFIG_INT_POW_KUNIT_TEST=3Dm
> CONFIG_INT_SQRT_KUNIT_TEST=3Dm
> CONFIG_INT_LOG_KUNIT_TEST=3Dm
> CONFIG_GCD_KUNIT_TEST=3Dm
> CONFIG_POLYNOMIAL_KUNIT_TEST=3Dm
> CONFIG_PRIME_NUMBERS_KUNIT_TEST=3Dm
> CONFIG_GLOB_KUNIT_TEST=3Dm
> CONFIG_PRANDOM_KUNIT_TEST=3Dm
> CONFIG_ARCH_USE_MEMTEST=3Dy
> # CONFIG_MEMTEST is not set
> # end of Kernel Testing and Coverage
>=20
> #
> # Rust hacking
> #
> # end of Rust hacking
> # end of Kernel hacking
>=20
> CONFIG_IO_URING_ZCRX=3Dy
> CONFIG_IO_URING_BPF=3Dy


--0BeLOy6mJa2WfAVg
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsqj0QACgkQFA3kzBSg
KbaowQ/+JQWQSOkEOyze6HXylwajBJ/2al8znNU5sIHd+cgKykK1PfooUUyx6xOf
czNuKeCJ/ZCGpVpv2oz6LMK1NCiYkESZvdpw/dZtp3YQ4agB7nOqZmNbMGOh5C+4
yQir7OcWIGWMOLUUtK8xSP0pyHaR/tyyc6JCiR8UFzMe9CXydFXMkh+AEWLZpB0I
KfW9+07qnrtqpq5ydd2MekTcURITVC2Dfape3wHiuQWqF+QKD9XAkAgumsisgiWF
p+w/c+ksXRwBJ+IKG2Ih2StcjPrT8jfB2F/5tpyRhNw8yWTdKyVe98JVx4ziwjOx
XTNJA0MEBPBVR/fiSWKSpX7NqAoOm9RYWTGpi5VXFZWFmuouSVuqMiAVV7983bHk
HAGJ0NWrKDRm6VZKA8Yvuc7nlcOBQCt40C684+llGE1QaNQ7YUcLTWU9H/w/Zen7
SEkf+5tRO9e8UNmvVAVUajWLeZcwepGMJRj9pQz32FrtpK4JMZ58ZUQPtwWuK4vK
hgL7YMb3f8OEwy7kWvHeAVZcuL7jFZ6KHOBHN25d3vq41XPyC35NjtGFx1xN3aik
vD3EzwtLu3qOVsKgUW26YNbMOuI08rPfCm8yp7x4yEntVzkpnXxy+0UmUUe7E5L3
P4NXaOPZ7x1i+N736OsnEu17Y9XXGS/ImHa8cJn29tQ5QOk7M3w=
=xjEk
-----END PGP SIGNATURE-----

--0BeLOy6mJa2WfAVg--


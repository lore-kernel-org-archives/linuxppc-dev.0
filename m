Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163BD606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Uz6ylbZS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtLLg1vYVz3bVW;
	Tue, 22 Dec 2026 01:32:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797863531;
	cv=none; b=ocIjKQl/gv30aj1CI3UBZs1Xv+SFkN3eFtubjpgOnYbjpCc5JZTHSY3hlVrGDhzE7wUiQTd/VRvJ9kjpD7HOHsEWXkzonoN7Dnk7LWQ4u4YmPPKYRAD+p9ry67iVLdvExrLXURj3+7irKuXZbYTmF9u0ledIIRpKhP2FSxYIqltw0+kEBEX732JyjW+AIQPuZLZ19WvCqPR/85PgfV7cUgBGBo7QghjEBMF80fhD83P21rXfWUJ8Xv+a1EsszzYzfxdVb2+7yY+p3bvibRNrRESC44nVXL239ROEoVOivTVQuuPFT13gawgZ5SWvfsOg686EXeNxMijEWNxXGWhJuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797863531; c=relaxed/relaxed;
	bh=TKVL2e9MU/QHO5nHcEIL0QvRlX0z2EHcyy/OGE9uRAo=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=EetsUcFjF7+8CVSP8tYITxynRbxFVgmSCrQg6mfxrgXDI5KAj0fZajNZIn9OGK07W87VekrVQwVWefB9qqMMPwKViX/qFI3Vb3HNlcDi1R0NGDOsjvLJEbAcBbmSSG2IkRw6yNqIPU7IVictE+guoy+qjCXRgPnwcK8/EQEulgV1d6Yz6Wa5p4gZYLDOfHlBezZh1QGh76/8udEts6i8WywkwvkokkRZ0n2Ixxny/A6XReS5b6w/zRQDJEyrXqj4/rBIKeMAIE1Ub83ybHdFDHdN0nq8SSZ+z3VVzreFPiZV3+o7kmp0evAS3KgZLSMa/oGgCMtl9pgMqAsDTLXrBQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Uz6ylbZS; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Uz6ylbZS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtLLc6mTsz2ygh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 01:32:08 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUK3k1561450;
	Mon, 21 Dec 2026 14:31:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=TKVL2e9MU/QHO5nHcEIL0QvRlX0z2EHcyy/OGE9uR
	Ao=; b=Uz6ylbZSUFhA9hOeV5WypfpAd1uDzc1C91ku/WsnLimepBOt+ydhMd11f
	CdQqeqejgfEWCf3eEWnSf86+sr8wxaF5SfOLCzeijAO1/DiF7OZKc9W0n4u8nqbE
	f4zqrmfxBbaKgfCFOmGEz1UEh3yGQv3gWMu54rnE8NRgjfa27Fge5mTV48Nk7d+o
	rSXwwl/KercY+pQm6TE2ltDDA86cmrYYm+pZjIixkFfMlzkt3b/gHgZ93mPTyn9L
	wKfCaBAPvEelUMBgE96Vzs8VFKONBu0dK7iTgmG4kPI5D2mNaZg38itLkOrZX5+7
	MHbuN5ExSnIqw1p7u/zZowhgfbsfQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp514y1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:31:43 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYWe6639453;
	Mon, 21 Dec 2026 14:31:42 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jw63n-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:31:42 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEVfhg13894214
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:31:41 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0C54B58056;
	Mon, 21 Dec 2026 14:31:41 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 79E595805A;
	Mon, 21 Dec 2026 14:31:32 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:31:32 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: David Matlack <dmatlack@google.com>, Alex Williamson <alex@shazbot.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>,
        Vipin Sharma <vipinsh@google.com>,
        Raghavendra Rao Ananta <rananta@google.com>,
        Alex Mastro <amastro@fb.com>, Sean Christopherson <seanjc@google.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Rubin Du <rubind@nvidia.com>,
        Josh Hilke <jrhilke@google.com>,
        Shivaprasad G Bhat <sbhat@linux.ibm.com>,
        Harsh Prateek Bora <harshpb@linux.ibm.com>, kvm@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-kselftest@vger.kernel.org, llvm@lists.linux.dev,
        linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 00/15] vfio: selftests: Add 64-bit PowerPC and sPAPR TCE v2 IOMMU support
Date: Mon, 21 Dec 2026 20:00:54 +0530
Message-ID: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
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
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXzCBRnI5gJOSy
 xZ5cNGPtvrRFYBIWFXBwBAt2AJ3DXvhlAxa2Jovr57DI97idu+68Sa4RFIomwkB8axV6Tllmhj7
 EAXce2l/k+Fix90Qa24gClTKPy77d4c=
X-Proofpoint-GUID: c5lnPVGwRzeWwTniiosggc3Xg38xJYBd
X-Proofpoint-ORIG-GUID: gtmshepur8zC_TP0g99LioElvGBBJeUQ
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b293850 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=1XWaLZrsAAAA:8
 a=pGLkceISAAAA:8 a=jhAXIl50SgPsT5Ra_2kA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXxazGsMaOg9NZ
 Pd2ELAKx6NV8Hcoqw0i/t+MSt1iFuwQbJaGD9lTyo2lhq2EFthffBvnt0duNJGG2oHmII0dvi9V
 I4QRK28AGJ6sUcHS8niqDWiwNmWubfdSMyBw5yq4c7+hJFEgBQFgRYRjq4fdl68k5e8SSE8QWcQ
 pKPBRzJW+Gv2qyMp0QbVW8WQlqm6+RBuYVaKZxLVNBmhKJbt30ZWmo5p2cX/0NOfRNN/gY6HYSt
 Uml2NStOCP29Vbzx7AnHth+iJOp5WUa9zcqjUtbgoJ1BIDrKclKNtRV/pTzR1Ldyw2WdWWDI5EP
 aN0JP6pgbe6xmvJQdPh0UVoajW49wtWABdKdJ3D9iETczWbETtKHdlbDYJTF/2WgeHWATOIhkWt
 4Ulp2IiLV3NKTq1rw9t6xeMk4Au2JQL5svRkY9tt1ArfCVOAWyHXNQhJAn16X1o+C+6B6UtVARt
 vZgpuR42nxNpngz8alg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1011 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The VFIO selftests currently build only for arm64 and x86, and use
iommufd as the default IOMMU backend. PowerPC hosts using the sPAPR TCE
IOMMU require the legacy VFIO group interface and memory registration
before DMA mapping, and the VFIO device cdev interface is not available
with CONFIG_SPAPR_TCE_IOMMU. The DMA address space is a default window
plus optional dynamic DMA windows (DDW) that userspace creates and
removes.

This series makes the selftests build and run on 64-bit PowerPC, adds
the sPAPR TCE v2 mode of the legacy VFIO container to libvfio, and
tests its window and mapping handling. The existing Type1 and iommufd
modes remain supported, and variants that a host cannot use are skipped.

Patches 1-4 prepare the build and the common code:

  1  Fix the VFIO_ASSERT_*() format specifiers, which warn where u64 is
     unsigned long long.
  2  Build for 64-bit PowerPC only. ARCH=powerpc also covers 32-bit, so
     the Makefile asks the compiler that lib.mk will use whether it
     targets __powerpc64__.
  3  Replace the fixed iommufd default with iommu_default_mode(), which
     picks the first supported backend, or the one named by
     $VFIO_SELFTESTS_IOMMU_MODE. A requested mode is never substituted.
  4  Skip fixture variants whose IOMMU mode the kernel or the device
     cannot use, instead of failing them.

Patches 5-6 add the sPAPR TCE v2 backend (iommu_spapr.c, built for
PowerPC only, with inline stubs elsewhere): discovery of the default
window and the DDW capabilities, window create/remove helpers, and
memory registration wrappers. The selftest only ever removes a window
it created, and never the platform default window.

Patches 7-9 test the window boundary arithmetic (no device needed),
the window lifecycle, and raw VFIO mappings in dynamic windows.

Patches 10-11 make the library mapping helpers work with the mode:
memory is registered before MAP_DMA and unregistered after UNMAP_DMA,
mapping and registration are tracked separately so a failed
unregistration can be retried, and ranges are checked against the
active window before anything is registered. The mode then becomes the
preferred default on hosts that support it.

Patch 12 lets tests skip when the IOVA space is too small, as with the
sPAPR default window, rather than terminating in the IOVA allocator.

Patches 13-15 test library mapping in the default and dynamic windows,
and the failure paths of DMA mapping and of window creation/removal.

Change log:
RFC v1 -> v1:
 - Rework the series from 6 to 15 patches and use the
   "vfio: selftests:" prefix for the commit subjects.
   (David Matlack, [1])
 - Patch 2: probe the compiler that lib.mk will use for
   __powerpc64__, taking GCC and LLVM target selection and
   CROSS_COMPILE into account. A compiler that cannot be run is an
   error instead of an empty build.
 - Patch 3: select an available IOMMU backend at runtime instead
   of requiring VFIO_SELFTESTS_IOMMU_MODE. Retain explicit backend
   selection and independent Type1 support.
   (David Matlack, [2])
 - Patch 3: detect the VFIO device cdev interface through the
   "vfio-dev" entry in /proc/devices, as /dev/vfio/devices only exists
   while a VFIO device is registered. Only ENOENT and ENODEV from
   open() mean that an interface is unavailable, other errors fail
   the test. The documentation is updated to match.
 - Patch 4: retain the generic IOMMU-mode test matrix and skip
   unsupported backend and device combinations.
   (David Matlack, [1])
 - Patch 4: skip on the backend-specific VFIO_SET_IOMMU errors, and
   accept EINVAL from a concurrent initialization only once the
   container has an IOMMU driver. Any other error fails the test.
 - Patches 5-6: separate sPAPR-specific code from the common IOMMU
   implementation and use static inline stubs on other architectures.
   (David Matlack, [3], [4])
 - Patches 5-6: use the vfio_iommu_*() prefix for VFIO IOMMU ioctl
   wrappers.
   (David Matlack, [5])
 - Patch 5: skip the test if the platform reports an empty default
   DMA window, and reject a window of one byte, as the common IOVA
   range code requires start < last.
 - Patch 6: only a window created by the selftest is owned and
   removed. A failed create or remove leaves the active window
   unchanged, and DDW is reported as unavailable if no window is
   left besides the default.
 - Patch 7: the boundary test needs no VFIO device and runs on every
   architecture the VFIO selftests support.
 - Patches 8-9: add dedicated DDW lifecycle and raw DMA mapping
   tests instead of implicitly creating DDWs through generic
   hugepage mapping tests.
   (David Matlack, [1], [6])
 - Patch 9: IOVA boundary probes outside of a window check the start
   IOVA against the default window, as the kernel selects the table
   from it, and mapping unregistered memory is expected to fail with
   -EPERM, as the container is only enabled by the first registration.
 - Patch 10: track mapping and registration of a region separately so
   that a failed unregistration can be retried, count the bytes
   unmapped before an error in unmap-all, reject mapping a region that
   is already tracked, and refuse to unmap an untracked range that
   overlaps a tracked mapping.
 - Patch 11: replace architecture-specific overflow expectations
   with backend-specific DMA range validation.
   (David Matlack, [7])
 - Patch 12: skip tests whose IOVA allocation requirements cannot
   be satisfied by the available DMA window.
   (David Matlack, [8])
 - Patch 12: map_bar_misaligned checks that its mapping fits like
   map_full_bar, and iova_allocator_alloc() reports an invalid size
   separately from running out of space.
 - Patch 13: test library mappings through explicit default and
   dynamic window variants while keeping generic DMA mapping
   tests independent of DDW creation.
   (David Matlack, [1], [6])
 - Patches 14-15: add tests of failed DMA mapping and unregistration,
   and of failed window creation and removal, which check that the
   window ownership, the active window and the default window are
   preserved.

Notes:
 - iommu_spapr.c is only built for 64-bit PowerPC. libvfio.mk is only
   included once the Makefile has decided that the target is
   supported, so the 32-bit case does not reach it.
 - vfio_iommu_spapr_register_memory() and its unregister counterpart
   return 0 or -errno.
 - The PowerPC word-size probe in the Makefile mirrors how lib.mk picks
   the compiler on purpose, as it has to run before lib.mk is
   included.

Testing:

Run on a 64-bit PowerPC host with a Broadcom device (14e4:1657, BDF
0016:01:00.0) bound to vfio-pci, in the default IOMMU mode, which is
sPAPR TCE v2. The host supports dynamic DMA windows, so the window tests
ran instead of skipping:

  vfio_pci_device_test         5 tests: pass 5, fail 0, skip 0
  vfio_dma_mapping_mmio_test  18 tests: pass 2, fail 0, skip 16
  vfio_dma_mapping_test       36 tests: pass 6, fail 0, skip 30
  vfio_spapr_ddw_test         26 tests: pass 26, fail 0, skip 0

  Total: 85 tests: pass 39, fail 0, skip 46

All executed sPAPR TCE v2 variants of the generic tests pass:
map_full_bar and map_bar_misaligned, dma_map_unmap with anonymous, 2M
and 1G hugetlb memory, and unmap_range, unmap_all and overflow.
map_partial_bar skips with "BAR too small", as the 64 KB BAR is a single
host page. All 26 test cases of vfio_spapr_ddw_test pass. They cover the
window boundaries, lifecycle, mapping and failure tests, and the library
mapping tests in the default and in a dynamic window.

The other modes skip, as the host does not provide them:

  vfio_type1_iommu, vfio_type1v2_iommu
      "IOMMU mode ... is not supported by this host"
  iommufd
      "IOMMU mode 'iommufd' is not supported by this host", as the
      kernel does not provide the VFIO device cdev with the sPAPR TCE
      IOMMU
  iommufd_compat_type1, iommufd_compat_type1v2
      VFIO_GROUP_GET_DEVICE_FD failed with "Operation not supported"

vfio_pci_driver_test, vfio_pci_sriov_uapi_test, vfio_iommufd_setup_test
and vfio_iova_allocator_test were not run. The series has not been
built or run on arm64 or x86, which patches 1-4 and 12 also affect.
QEMU-based DDW reproduction has not been validated.

The series is based on mainline at 015013480955.

Previous RFC:
https://lore.kernel.org/all/20260703032806.40946-1-nnmlinux@linux.ibm.com/

RFC review references:

[1] Cover letter review:
https://lore.kernel.org/all/akwyZvbv7Fg8mfB2@google.com/

[2] Automatic IOMMU backend selection:
https://lore.kernel.org/all/akwiz5fpVRSWQEBC@google.com/

[3] Separate sPAPR implementation:
https://lore.kernel.org/all/akwmVUE6w_4mesUO@google.com/

[4] Static inline architecture stubs:
https://lore.kernel.org/all/CALzav=eB5NwrHNq4bm2ooSFmTtGk3sfUk7_k+iE+Kwm+Jc9LFA@mail.gmail.com/

[5] VFIO IOMMU ioctl wrapper naming:
https://lore.kernel.org/all/akwpd6TXTH_pIgKJ@google.com/

[6] Explicit default and dynamic window test variants:
https://lore.kernel.org/all/akwtI2ixuRBHYCyy@google.com/

[7] Backend-specific DMA overflow handling:
https://lore.kernel.org/all/akwwcxwTojeAQHeW@google.com/

[8] DMA window capacity prerequisites:
https://lore.kernel.org/all/akwvGT04JHkjcKVQ@google.com/

Thanks to David Matlack for the thorough RFC review and valuable
feedback that helped shape this series.

Narayana Murty N (15):
  vfio: selftests: Fix 64-bit assertion format specifiers
  vfio: selftests: Enable builds on 64-bit PowerPC
  vfio: selftests: Select IOMMU backends at runtime
  vfio: selftests: Skip unsupported IOMMU configurations
  vfio: selftests: Add sPAPR TCE v2 IOMMU support
  vfio: selftests: Add sPAPR DMA window helpers
  vfio: selftests: Test sPAPR DMA window boundaries
  vfio: selftests: Test sPAPR DMA window lifecycle
  vfio: selftests: Test DMA mappings in sPAPR windows
  vfio: selftests: Support sPAPR DMA memory registration
  vfio: selftests: Validate sPAPR DMA mapping ranges
  vfio: selftests: Handle limited IOVA space
  vfio: selftests: Test sPAPR DMA mappings
  vfio: selftests: Test sPAPR DMA mapping failures
  vfio: selftests: Test sPAPR DMA window failures

 Documentation/driver-api/vfio-selftests.rst   |   28 +
 tools/testing/selftests/vfio/Makefile         |   43 +-
 .../vfio/lib/include/libvfio/assert.h         |    5 +-
 .../vfio/lib/include/libvfio/iommu.h          |   72 +-
 .../vfio/lib/include/libvfio/iommu_spapr.h    |  257 ++++
 .../vfio/lib/include/libvfio/iova_allocator.h |    1 +
 tools/testing/selftests/vfio/lib/iommu.c      |  254 +++-
 .../testing/selftests/vfio/lib/iommu_spapr.c  |  417 ++++++
 .../selftests/vfio/lib/iova_allocator.c       |   28 +-
 tools/testing/selftests/vfio/lib/libvfio.mk   |    4 +
 .../selftests/vfio/lib/vfio_pci_device.c      |   78 +-
 .../vfio/vfio_dma_mapping_mmio_test.c         |    7 +
 .../selftests/vfio/vfio_dma_mapping_test.c    |    9 +
 .../selftests/vfio/vfio_iova_allocator_test.c |   79 +
 .../selftests/vfio/vfio_pci_device_test.c     |    4 +-
 .../selftests/vfio/vfio_pci_driver_test.c     |   17 +-
 .../selftests/vfio/vfio_pci_sriov_uapi_test.c |    3 +
 .../selftests/vfio/vfio_spapr_ddw_test.c      | 1321 +++++++++++++++++
 18 files changed, 2596 insertions(+), 31 deletions(-)
 create mode 100644 tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h
 create mode 100644 tools/testing/selftests/vfio/lib/iommu_spapr.c
 create mode 100644 tools/testing/selftests/vfio/vfio_iova_allocator_test.c
 create mode 100644 tools/testing/selftests/vfio/vfio_spapr_ddw_test.c

-- 
2.54.0


